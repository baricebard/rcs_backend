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
use app\common\service\game\driver\tcg\S3sheng;

class TcgS3 extends Game implements Driver
{

    protected $product_type = 4;
    protected $user_table = 'UserTcgS3';
    protected $order_table = 'OrderTcgS3';
    var $code = 's3s';
    protected $api_specify_prefix_code = 'cam';

    var $acc_length_min = 8;    //賬號最低長度限制
    var $acc_length_max = 23;   //賬號最長位數限制
    var $pwd_length_min = 6;    //密碼最低長度限制
    var $pwd_length_max = 12;   //密碼最長位數限制

    public function forward($login_id,$pwd,$param=null){
        if(empty($param['forward_type'])||
            empty($param['name'])
        ){
            return [
                'code'=> '110401tcgs301',
                'msg' => '參數錯誤'
            ];
        }

        $api = new S3sheng();
        $api->kick($login_id);
        $res = $api->login($login_id,$param['name']);

        if(isset($res->access_key)){

            if($param['forward_type'] == 'mobile'){
                $forward_type = 'mobile';
            } else if($param['forward_type'] == 'web'){
                $forward_type = 'ibc';
            } else {
                $forward_type = $param['forward_type'];
            }

            $access_key = (string)$res->access_key;
            $url = "{$api->site}/{$forward_type}/direct-login.php?activekey={$access_key}&acc={$login_id}&langs=2";
            $ret = [
                'code'=> '0',
                'data' =>[
                    'type' => 'link',   //html
                    'content' => $url,
                ]
            ];
        } else {
            $ret = [
                'code' => (string)$res->error_code,
                'msg' => 'forward fail',
                'data' => [
                    'key' => (string)$res->key,
                    'error_code' => (string)$res->error_code,
                    'error_line' => (string)$res->error_line
                ]
            ];
        }

        return $ret;
    }

    public function getOrderSerial(){

    }


    //應該要限制當日期, 以日期的開始跟結束為準，不要跨日。
    public function getOrderList($start_ts,$end_ts,$login_id=''){

        $api = new S3sheng();

        if(empty($start_ts)){
            $today_start = strtotime(date('Y-m-d 00:00:00',$start_ts));
        }

        //dump($bat_list);
        //$ret = ['err'=>1,'msg'=>'getOrderList','data'=>[]];


        $ret= $api->getOrderList();

        foreach($ret['data'] as &$order){
            $this->prepareOrder($order);
        }

        return $ret;
    }

    public function prepareOrder(&$order){
        $user_model = 'model'.$this->user_table;
        //dump($user_model);

        $user = $this->$user_model->getInfo(['login_id'=>$order['account_code']]);

        $order['login_id'] = $order['account_code'];
        $order['site_sn'] = $user['site_sn'];
        $order['acc_time'] = strtotime($order['date_created']);

        unset($order['account_code']);
    }

    public function withdraw($login_id,$amount,$order_id){

        $api = new S3sheng();
        $res = $api->withdraw($login_id,$amount,$order_id);


        if(isset($res->total_amount)){

            $ret = [
                'code' => '0',
                'msg' => 'withdraw done.',
                'data' => (double)$res->total_amount,
                'transaction_id' => (string)$res->transaction_id
            ];

        } else {
            $ret = [
                'code' => (string)$res->error_code,
                'msg' => 'withdraw fail.',
                'data' => [
                    'key' => (string)$res->key,
                    'error_code' => (string)$res->error_code,
                    'error_line' => (string)$res->error_line
                ]
            ];
        }

        return $ret;
    }

    public function deposit($login_id,$amount,$order_id){

        $api = new S3sheng();
        $res = $api->deposit($login_id,$amount,$order_id);

        if(isset($res->total_amount)){

            $ret = [
                'code' => '0',
                'msg' => 'deposit done.',
                'data' => (double)$res->total_amount,
                'transaction_id' => (string)$res->transaction_id
            ];

        } else {

            $ret = [
                'code' => (string)$res->error_code,
                'msg' => 'deposit fail.',
                'data' => [
                    'key' => (string)$res->key,
                    'error_code' => (string)$res->error_code,
                    'error_line' => (string)$res->error_line
                ]
            ];
        }

        return $ret;
    }

    //取得点数
    public function getBalance($login_id){

        $api = new S3sheng();
        $res = $api->getBalance($login_id);

        if(isset($res->credit_left)) {

            $ret = [
                'code' => '0',
                'msg' => 'getBalance',
                'data' => (double)$res->credit_left
            ];

        } else {
            $ret = [
                'code' => (string)$res->key,
                'msg' => 'balance fail',
                'data' => [
                    'key' => (string)$res->key,
                    'error_code' => (string)$res->error_code,
                    'error_line' => (string)$res->error_line
                ]
            ];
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
                'code' => 'TcgS3DriverReg01',
                'msg' => "賬號長度應大於{$this->acc_length_min},小於{$this->acc_length_max}",
            ];
        }

        //三昇平台無密碼，不需要檢查
//        $pwd_len = strlen($pwd);
//        if($pwd_len < $this->pwd_length_min || $pwd_len > $this->pwd_length_max){
//            return $ret = [
//                'code' => 'TcgDriverReg02',
//                'msg' => "密碼長度應大於{$this->pwd_length_min},小於{$this->pwd_length_max}",
//            ];
//        }

        $api = new S3sheng();
        $res = $api->login($login_id,$nick_name);

        if((isset($res->access_key))||
            (isset($res->error_code) && (string)$res->error_code === 'RAAK-1a')){
            $ret = [
                'code' => '0',
                'msg' => 'registrar',
            ];
        } else {
            $ret = [
                'code' => (string)$res->error_code,
                'msg' => 'registrar fail.',
            ];
        }

        return $ret;
    }

    // 產生用戶數據
    private function genUser($user){
        $pM = Loader::model('Provider');
        $provider = $pM->getProviderByCode($this->code);
        $account_prefix = $provider['prefix'];

        $user_name = $user['user_id'];
        if(strlen($user_name)+strlen($provider['prefix']) < $this->acc_length_min){
            $user_name = str_pad($user_name,$this->acc_length_min,'0',0);
        }

        //大小寫限制
        $login_name = $this->api_specify_prefix_code.strtolower($account_prefix.$user_name);

        $provider_user = [
            'user_id' => $user['user_id'],
            'user_sn' => $user['user_sn'],
            'login_id' => $login_name,
            //'pwd' => substr(uniqid(),0,$this->pwd_length_max),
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
            'driver_name' => 'TcgS3驱动',
            'driver_class' => 'TcgS3',
            'driver_describe' => 'Tcg三昇運動體育平台',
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