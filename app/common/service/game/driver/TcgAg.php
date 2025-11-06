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
use app\common\service\game\driver\tcg\AsiaGame;

//110402
class TcgAg extends Game implements Driver
{

    protected $product_type = 4;
    protected $user_table = 'UserTcgAg';
    protected $order_table = 'OrderTcgAg';
    var $code = 'ag';

    var $acc_length_min = 4;    //賬號最低長度限制
    var $acc_length_max = 14;   //賬號最長位數限制
    var $pwd_length_min = 6;    //密碼最低長度限制
    var $pwd_length_max = 12;   //密碼最長位數限制

    public function forward($login_id,$pwd,$param){

        if(empty($param['game_code'])
        ){
            return [
                'code'=> '110402tcgag01',
                'msg' => '參數不足'
            ];
        }

        $api = new AsiaGame();

        $game_mode = '1';   //1正式 0测试
        $platform = 'html5';
        $view = '';

        $game_code = 'A00070'; //todo::查这个什麽意思

        $res = $api->login($login_id, $this->product_type, $game_mode, $game_code, $platform, $view);

        if($res['status'] == 0){

            $ret = [
                'code'=> '0',
                'data' =>[
                    'type' => 'link',   //html
                    'content' => $res['game_url'],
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

        $api = new AsiaGame();

        //時間戳轉batch_name
        $today_start = strtotime(date('Y-m-d 00:00:00',$start_ts));
        $now_ts = time();

        $bat_list = [];
        //900秒一分鐘,
        for($bat_ts = $today_start;$bat_ts <= $end_ts;$bat_ts+=900){
            if($start_ts - $bat_ts<=900){   //900秒為一間隔，小於一個間隔
                array_push($bat_list,date('YmdHi',$bat_ts));
            }
        }
        //dump($bat_list);

        $ret = ['code'=>'0','msg'=>'getOrderList','data'=>[],'batch_list'=>$bat_list,'err_list'=>[]];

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

        return $ret;
    }

    public function prepareOrder(&$order){

        //dump($order);
        $user_model = 'model'.$this->user_table;
        //dump($user_model);

        $user = $this->$user_model->getInfo(['login_id'=>$order['username']]);

        $order['login_id'] = $order['username'];
        $order['site_sn'] = $user['site_sn'];
        //$order['acc_time'] = strtotime($order['transactionTime']);
        $order['acc_time'] = strtotime($order['betTime']);

        $order['jackpotCommission'] = $order['additionalDetails']['jackpotCommission'];
        $order['result']            =$order['additionalDetails']['result'];
        $order['loginIp']           =$order['additionalDetails']['loginIp'];
        $order['deviceType']        =$order['additionalDetails']['deviceType'];
        $order['playType']          =$order['additionalDetails']['playType'];
        $order['room']           =$order['additionalDetails']['room'];
        $order['roomBet']          =$order['additionalDetails']['roomBet'];
        $order['tableCode']         =$order['additionalDetails']['tableCode'];
        $order['gameStartTime']     =$order['additionalDetails']['gameStartTime'];
        $order['gameEndTime']       =$order['additionalDetails']['gameEndTime'];
        $order['platformType']      =$order['additionalDetails']['platformType'];

        unset($order['username']);
        unset($order['additionalDetails']);
        //dump($order);
    }

    public function withdraw($login_id,$amount,$order_id){

        $api = new AsiaGame();
        $trans_type = 2; //1轉入 2轉出

        $res = $api->fundsTransfer($login_id, $this->product_type, $trans_type, $amount, $order_id);

        if($res['code'] == '0'){

            $ret = [
                'code' => '0',
                'msg' => 'withdraw done.',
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

    public function deposit($login_id,$amount,$order_id){

        $api = new AsiaGame();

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

        $api = new AsiaGame();

        $res = $api->getBalance($login_id,$this->product_type);

        if($res['code'] === '0' ) {

            $ret = [
                'code' => '0',
                'msg' => 'getBalance',
                'data' => (double)$res['data']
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
                'code' => 'TcgAgDriverReg01',
                'msg' => "賬號長度應大於{$this->acc_length_min},小於{$this->acc_length_max}",
            ];
        }

        $pwd_len = strlen($pwd);
        if($pwd_len < $this->pwd_length_min || $pwd_len > $this->pwd_length_max){
            return $ret = [
                'code' => 'TcgAgDriverReg02',
                'msg' => "密碼長度應大於{$this->pwd_length_min},小於{$this->pwd_length_max}",
            ];
        }

        $api = new AsiaGame();
        $res = $api->createAccount($login_id,$pwd);

        //建立用戶的規則及順序
        if($res['code'] == '0'){
            $ret = [
                'code' => '0',
                'msg' => 'registrar'
            ];
        } else {
            $ret = $res;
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
            'driver_name' => 'TcgAg驅動',
            'driver_class' => 'TcgAg',
            'driver_describe' => 'TcgAg真人視訊接口',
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