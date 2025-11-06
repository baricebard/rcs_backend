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
use app\common\service\game\driver\tcg\TcGame;

class Tcg extends Game implements Driver
{

    protected $product_type = 2;
    protected $user_table = 'UserTcg';
    protected $order_table = 'OrderTcg';
    var $code = 'tcg';

    var $acc_length_min = 4;    //賬號最低長度限制
    var $acc_length_max = 14;   //賬號最長位數限制
    var $pwd_length_min = 6;    //密碼最低長度限制
    var $pwd_length_max = 12;   //密碼最長位數限制

    public function forward($login_id,$pwd,$param){

        $api = new TcGame();
        $game_mode = '1';   //1真钱 0试玩
        $game_code = 'Lobby';   //直接进大厅
        $platform = 'html5';    //
        $view = 'Lobby';    //跳转到哪个页面

        $res = $api->login($login_id, $this->product_type, $game_mode, $game_code, $platform, $view);
        //dump($login_res);

        if($res['status'] == 0){
            $ret = [
                'code'=> '0',
                'data' =>[
                    'type' => 'link',   //html
                    'content' => "http://lotto.kmi88.com/{$res['game_url']}",
                ]
            ];

        } else {
            $ret =[
                'code' => $res['status'],
                'msg' => $res['error_desc'],
            ];
        }

        return $ret;
    }

    //應該要限制當日期, 以日期的開始跟結束為準，不要跨日。
    public function getOrderList($start_ts,$end_ts,$login_id=''){

        $api = new TcGame();

        //時間戳轉batch_name
        $today_start = strtotime(date('Y-m-d 00:00:00',$start_ts));

        $bat_list = [];
        //900秒一分鐘,
        for($bat_ts = $today_start;$bat_ts <= $end_ts;$bat_ts+=900){
            if($start_ts - $bat_ts<=900){   //900秒為一間隔，小於一個間隔
                array_push($bat_list,date('YmdHi',$bat_ts));
            }
        }
        //dump($bat_list);

        $ret = [
            'code'=>'0',
            'msg'=>'getOrderList',
            'data'=>[],
            'batch_list'=>$bat_list,
            'err_list'=>[]
        ];

        //$order_list = [];
        foreach($bat_list as $batch_name){
            $res = $api->getOrderList($batch_name);
            //dump($res);
            if($res['code'] == '0' ){
                foreach ($res['data'] as $order){
                    $this->prepareOrder($order);    //
                    array_push($ret['data'],$order);
                }
            } else {
                array_push($ret['err_list'],$res);
            }
        }

        //dump($ret);

        return $ret;
    }

    public function prepareOrder(&$order){
        //dump($order);

        $user_model = 'model'.$this->user_table;
        //dump($user_model);

        $user = $this->$user_model->getInfo(['login_id'=>$order['username']]);

        //dump($this->$user_model->getLastSql());

        $order['login_id'] = $order['username'];
        $order['site_sn'] = $user['site_sn'];
        //$order['acc_time'] = strtotime($order['drawTime']);
        $order['acc_time'] = strtotime($order['bettingTime']);

        unset($order['username']);

        //dump($user);
        //dump($order);
        //exit;
    }

    public function withdraw($login_id,$amount,$order_id){

        $api = new TcGame();
        $trans_type = 2; //1轉入 2轉出

        $res = $api->fundsTransfer($login_id, $this->product_type, $trans_type, $amount, $order_id);

        if($res['code'] == '0'){

            $ret = [
                'code' => '0',
                'msg' => 'withdraw done',
            ];

            $balance = $this->getBalance($login_id);

            if($balance['code'] == '0'){
                $ret['data'] = $balance['data'];
            }
        } else {
            $log['status'] = 'withdraw fail';
            $ret = $res;
        }

        return $ret;
    }

    public function deposit($login_id,$amount,$order_id){

        $api = new TcGame();
        $trans_type = 1; //1轉入 2轉出
        $res = $api->fundsTransfer($login_id, $this->product_type, $trans_type, $amount, $order_id);

        if($res['code'] == '0'){

            $ret = [
                'code' => '0',
                'msg' => 'deposit done.',
            ];

            $balance = $this->getBalance($login_id);

            if($balance['code'] == '0'){

                $ret['data'] = $balance['data'];
            }
        } else {
            $ret = $res;
        }

        return $ret;
    }

    //取得点数
    public function getBalance($login_id){
        //dump('driver tcg getBalance');
        //dump($user_id);


        //查詢余額
        $api = new TcGame();

        $res = $api->getBalance($login_id,$this->product_type);


        if($res['code'] == '0' ) {

            $ret = [
                'code' => '0',
                'msg' => 'getBalance',
                'data' => (double)$res['data']
            ];

        } else {
            $ret = $res;
        }
        //dump($ret);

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
                'code' => 'TcgDriverReg01',
                'msg' => "賬號長度應大於{$this->acc_length_min},小於{$this->acc_length_max}",
            ];
        }

        $pwd_len = strlen($pwd);
        if($pwd_len < $this->pwd_length_min || $pwd_len > $this->pwd_length_max){
            return $ret = [
                'code' => 'TcgDriverReg02',
                'msg' => "密碼長度應大於{$this->pwd_length_min},小於{$this->pwd_length_max}",
            ];
        }

        $api = new TcGame();
        $res = $api->createAccount($login_id,$pwd);

        //建立用戶的規則及順序
        if($res['code'] == '0'){

            $ret = [
                'code' => '0',
                'msg' => 'registrar',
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
        //$login_name = strtoupper($account_prefix.$user_name);
        //大小寫限制
        $login_name = strtolower($account_prefix.$user_name);

        $provider_user = [
            'user_id' => $user['user_id'],
            'user_sn' => $user['user_sn'],
            'login_id' => $login_name,
            'pwd' => substr(uniqid(),0,$this->pwd_length_max),
            'name'=> $user['name'],
            'act_type' => 1,    //1真钱,0试玩
            'odd_type' => 'A',
            'currency' => '',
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
            'driver_name' => 'Tcg驱动',
            'driver_class' => 'Tcg',
            'driver_describe' => 'Tcg彩票平台',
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