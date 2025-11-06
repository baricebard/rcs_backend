<?php
/**
 * Created by PhpStorm.
 * User: Administrator
 * Date: 2018/5/8/008
 * Time: 22:40
 */

namespace app\common\service\game\driver;

use app\common\service\game\Driver;
use app\common\service\Game;
use app\common\service\game\driver\cq9\GameBoy;

//110401cq901
class Cq9 extends Game implements Driver
{

    protected $user_table = 'UserCq9';
    protected $order_table = 'OrderCq9';
    //protected $name = 'UserCq9';
    protected $code = 'cq9';

    var $acc_length_min = 6;    //賬號最低長度限制
    var $acc_length_max = 12;   //賬號最長位數限制
    var $pwd_length_min = 6;    //賬號最低長度限制
    var $pwd_length_max = 12;   //賬號最長位數限制

    public function resetPwd($user_id){
        $provider_user = Db::name($this->name)->where('user_id','=',$user_id)->find();

        $api = new GameBoy();
        $res = $api->playerPwd($provider_user['login_id'],$provider_user['pwd']);

        return $res;
    }

    public function forward($login_id,$pwd,$param){

        //dump('cq9 forward');
        if(empty($param['gamecode'])||
            empty($param['forward_type'])||
            empty($param['lang'])
        ){
            return [
                'code'=> '110401cq901',
                'msg' => '參數錯誤'
            ];
        }

        $api = new GameBoy();
        $login_res = $api->login($login_id,$pwd);

        //dump($login_res);
        if($login_res['status']['code'] == 0){

            $res = $api->playerGamelink(
                $login_res['data']['usertoken'],
                'cq9',
                $param['gamecode'],
                $param['forward_type'],
                $param['lang']
            );

            $ret = [
                'code'=> '0',
                'data' =>[
                    'type' => 'link',   //html
                    'content' => $res['data']['url']
                ]
            ];

        } else {
            $ret = [
                'code' => $login_res['status']['code'],
                'msg' => $login_res['status']['message'],
            ];
        }

        return $ret;
    }


    //這裡設計為可以跨日，應改為不可跨日。
    public function getOrderList($start_ts,$end_ts,$login_id=''){

        //$start = $api->creatTime($start_ts);
        //$end = $api->creatTime($end_ts);

        $start_real = strtotime(date('Y-m-d 00:00:00',$start_ts));
        $section_start = $start_real;

        $api = new GameBoy();
        $order_list = [];
        //一次抓24小時
        do{

            if($end_ts > $section_start +86399){
                $section_end = $section_start +86399;
            } else {
                $section_end = $end_ts ;
            }

            $res = $api->getOrderList($section_start,$section_end,'1',$login_id,'500');

            if($res['code'] == '0'){
                foreach ($res['data'] as $order){

                    $this->prepareOrder($order);    //
                    array_push($order_list,$order);
                }
            } else {
                //收多少顯示多少, 如果中斷直接跳出回圈, 注單還是會顯示
                break;
            }

            $section_start += 86400;
        }while($section_end<$end_ts);

        if($res['code'] == '0'){
            $ret = [
                'code' => '0',
                'msg' => 'getOrderList',
                'data' => $order_list
            ];
        } else {
            $ret = [
                'code'=> $res['code'],
                'msg'=> $res['msg'],
                'data' => $order_list   //有可能是跨日期第二次抓注單才出錯
            ];
        }

        return $ret;
    }
    
    //注單數據修改為符合數據表
    public function prepareOrder(&$order){

        $user_model = 'model'.$this->user_table;
        //dump($user_model);

        $user = $this->$user_model->getInfo(['login_id'=>$order['account']]);

        $order['login_id'] = $order['account'];
        $order['site_sn'] = $user['site_sn'];
        //$order['acc_time'] = strtotime($order['endroundtime']);
        $order['acc_time'] = strtotime($order['bettime']);
        $order['detail'] = json_encode($order['detail']);
        $order['order_status'] = $order['status'];
        unset($order['account']);
        unset($order['status']);
        //dump($order);
    }



    public function withdraw($login_id,$amount,$order_id){

        $api = new GameBoy();

        $res = $api->withdraw($login_id,$amount,$order_id);

        if($res['code'] == '0'){

            $ret = [
                'code' => '0',
                'msg' => 'withdraw',
                'data' => $res['data']
            ];
        }  else {
            $ret = $res;
        }

        return $ret;
    }

    public function deposit($login_id,$amount,$order_id){

        $api = new GameBoy();

        $res = $api->deposit($login_id,$amount,$order_id);

        if($res['code'] == '0'){

            $ret = [
                'code' => '0',
                'msg' => 'deposit',
                'data' => $res['data']
            ];
        }  else {
            $ret = $res;
        }

        return $ret;
    }

    //取得点数,檢查賬號,
    //1. 賬號是否存在 不存在則建立
    //2. 查詢餘額,在PT上賬號是否存在, 不存在則建立
    public function getBalance($login_id){

        //查詢余額
        $api = new GameBoy();
        $res = $api->getBalance($login_id);

        //dump($res);

        if($res['code'] == '0' ) {

            $ret = [
                'code' => '0',
                'msg' => 'getBalance',
                'data' => (double)$res['data']['balance']
            ];

        } else {
            $ret = $res;
        }

        return $ret;
    }


    //新增或更新 provider_user
    public function saveUser(&$provider_user){
        $pM = Db::name($this->name);
        if(empty($provider_user['pu_id'])){
            $pM->insertGetId($provider_user);
        } else {
            $pM->update($provider_user);
        }
    }

    //取得用戶,若不存在用戶則建立用戶
    public function registrar($login_id,$pwd,$nick_name){

        $acc_len = strlen($login_id);
        if($acc_len < $this->acc_length_min || $acc_len > $this->acc_length_max){
            return $ret = [
                'code' => 'Cq9DriverReg01',
                'msg' => "賬號長度應大於{$this->acc_length_min},小於{$this->acc_length_max}",
            ];
        }

        $pwd_len = strlen($pwd);
        if($pwd_len < $this->pwd_length_min || $pwd_len > $this->pwd_length_max){
            return $ret = [
                'code' => 'Ca9DriverReg02',
                'msg' => "密碼長度應大於{$this->pwd_length_min},小於{$this->pwd_length_max}",
            ];
        }

        $api = new GameBoy();
        $res = $api->createAccount($login_id,$pwd,$nick_name);

        //dump($res);
        //建立用戶的規則及順序
        if($res['code'] == '0' || $res['code'] == '6'){
            $ret = [
                'code' => '0',
                'msg' => 'registrar',
                //'data'=> $provider_user
            ];
        } else {
            $ret = $res;
        }

        return $ret;
    }

    /**
     * 產生用戶數據
     */
    private function genUser($user){
        $pM = Loader::model('Provider');
        $provider = $pM->getProviderByCode($this->code);
        $account_prefix = $provider['prefix'];

        $user_name = $user['user_id'];
        if(strlen($user_name)+strlen($provider['prefix']) < $this->acc_length_min){
            $user_name = str_pad($user_name,$this->acc_length_min,'0',0);
        }
        $login_name = strtoupper($account_prefix.$user_name);

        $provider_user = [
            'user_id' => $user['user_id'],
            'user_sn' => $user['user_sn'],
            'login_id' => $login_name,
            'pwd' => uniqid(),
            'name'=> $user['name'],
            'act_type' => 1,    //1真钱,0试玩
            'odd_type' => 'A',
            'currency' => 'CNY',
            'reg_time' => time(),
            'lastlogin_time' => 0,
            'status' => 0,
            'is_work' => 0
        ];

        return $provider_user;
    }

    /**
     * 获取驱动参数
     */
    public function getDriverParam(){
        return [
            'game_url' => '调用地址',
            'authorization' => '密钥',
        ];
    }

    /**
     * 获取基本信息
     */
    public function driverInfo(){
        return [
            'driver_name' => 'Cq9驱动',
            'driver_class' => 'Cq9',
            'driver_describe' => 'CQ9電子遊戲平台',
            'author' => 'andy',
            'version' => '0.0.1'
        ];
    }

    /**
     * 配置信息
     */
    public function config(){

    }

}