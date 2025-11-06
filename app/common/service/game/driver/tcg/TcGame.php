<?php
/**
 * Created by PhpStorm.
 * User: andy
 * Date: 2017/12/23
 * Time: 15:12
 */

namespace app\common\service\game\driver\tcg;


class TcGame
{
    function __construct(){
        $this->url = 'http://www.connect4play.com/doBusiness.do';
        $this->merchant_code = 'kaimei';		//代理商号
        $this->desKey = 'g0e2BtOY';				//加密金钥
        $this->signKey = '8rkdSUYMTdfq1N6g';			//加密签名档
        $this->currency = 'CNY'; 						//币别
    }

    public function getOrderList($batch_name){
        //echo 'getOrderList<br>';
        $param = [
            'method'=>'glsoh',
            'batch_name'=>$batch_name
        ];

        $order_list = [];
        $total_page = 1;

        for($page=1; $page<=$total_page;$page++){
            //echo '$page='.$page.'<br>';
            $param['page'] = $page;
            //dump($param);
            $res = $this->send_require($param);
            if($res['status'] == 0) {
                foreach ($res['orders'] as $order){
                    array_push($order_list,$order);
                }
            } else {
                $ret = [
                    'code' => $res['status'],
                    'msg' => $res['error_desc']
                ];
                return $ret;
            }
        }

        return ['code' => '0','msg'=>'getOrderList','data'=>$order_list];
    }



    /**
     * 2.7. GAME LIST API 游戏列表接口
     * @param int $product_type 产品代码
     * @param string $platform 	平台 - flash or html5 or all
     * @param string $client_type 	终端设备 - pc:电脑客户端, phone:手机客户端, web:网页浏览器, html5:手机浏览器
     * @param string $game_type 	游戏类型 - RNG, LIVE, PVP
     * @param int $page 		第几页 - 如果没有值默认为 page = 1
     * @param int $page_size 	每页显示几笔
     * @return array
     */
    public function getGameList($product_type, $platform, $client_type, $game_type, $page, $page_size){
        $param = [
            'method'=>'tgl',
            'product_type'=>$product_type,
            'platform'=>$platform,
            'client_type'=>$client_type,
            'game_type'=>$game_type,
            'page'=>$page,
            'page_size'=>$page_size
        ];
        //print_r($param);
        $res = $this->send_require($param);

        return $res;
    }

    /**
     * 2.6. LAUNCH GAME API 启动游戏接口 - 彩票游戏
     * @param string $username 	会员名称
     * @param int $product_type 彩票代码为 2
     * @param int $game_mode 	值1=正式 值0=测试
     * @param int $game_code 	游戏编码
     * @param string $platform 	平台 flash，html5
     * @param string $view 		平台
     * @return array
     */
    public function login($username, $product_type, $game_mode, $game_code, $platform, $view){
        /** Lottery GAME 彩票游戏 **/
        // 模式 目前只能使用 Traditional 传统及 Traditional_Mobile 传统_移动两种模式
        $lottery_bet_mode = 'Traditional';
        //$series = [];
        $series = [
            [
                'game_group_code'=>'SSC',
                'prize_mode_id'=>1,
                'max_series'=>1980,
                'min_series'=>1700,
                'max_bet_series'=>1980,
                'default_series'=>1700
            ],
            [
                'game_group_code'=>'11X5',
                'prize_mode_id'=>1,
                'max_series'=>1916,
                'min_series'=>1660,
                'max_bet_series'=>1916,
                'default_series'=>1660
            ],
            [
                'game_group_code'=>'LF',
                'prize_mode_id'=>1,
                'max_series'=>1980,
                'min_series'=>1700,
                'max_bet_series'=>1980,
                'default_series'=>1700
            ],
            [
                'game_group_code'=>'PK10',
                'prize_mode_id'=>1,
                'max_series'=>1980,
                'min_series'=>1700,
                'max_bet_series'=>1980,
                'default_series'=>1700
            ],
            [
                'game_group_code'=>'LHC',
                'prize_mode_id'=>1,
                'max_series'=>1980,
                'min_series'=>1700,
                'max_bet_series'=>1980,
                'default_series'=>1700
            ]

        ];
        $param = [
            'username'=>$username,
            'method'=>'lg',
            'product_type'=> $product_type,
            'game_code'=>$game_code,
            'game_mode'=>$game_mode,
            'platform'=>$platform,
            'lottery_bet_mode'=>$lottery_bet_mode,
            'view'=>$view,
            'series'=>$series
        ];
        //print_r($param);
        $res = $this->send_require($param);
        //dump($res);


        return $res;
    }


    /**
     * 2.4. FUND TRANSFER API 资金转账接口
     * @param string $username			会员名称
     * @param string $product_type   	产品代码
     * @param int $trans_type  	值1=转入到  值2=转出
     * @param string $amount			金额
     * @param string $reference_no		訂單號碼
     * @return array
     */
    public function fundsTransfer($username, $product_type, $trans_type, $amount, $reference_no){
        $param = [
            'username' => $username,
            'method' => 'ft' ,
            'product_type' => $product_type,
            'fund_type' => $trans_type,
            'amount' => $amount,
            'reference_no' => $reference_no
        ];

        //print_r($param);
        $res = $this->send_require($param);

        if($res['status'] == 0){
            $ret =[
                'code' => '0',
                'msg' => 'fundsTransfer',
            ];
        } else {
            $ret =[
                'code' => $res['status'],
                'msg' => $res['error_desc'],
            ];
        }

        return $ret;
    }

    /**
     * 2.3. GET BALANCE API 获取余额接口
     * @param string $username  會员名称
     * @param string $product_type 	产品代码 1.pvp game  2.lotto game
     * @return array
     */
    public function getBalance($username,$product_type){
        $params = ['username' => $username , 'method' => 'gb' , 'product_type' => $product_type];
        //print_r($getBalanceParams);
        $res = $this->send_require($params);

        //dump($res);

        if($res['status'] == 0){
            $ret =[
                'code' => '0',
                'msg' => 'getBalance',
                'data' => $res['balance']
            ];
        } else {
            $ret =[
                'code' => $res['status'],
                'msg' => $res['error_desc'],
            ];
        }

        return $ret;
    }

    public function createAccount($username, $password ){
        $param = ['username' => $username, 'currency' => $this->currency, 'method' => 'cm', 'password' => $password];
        //print_r($getBalanceParams);
        $res = $this->send_require($param);
        if($res['status'] == 0){
            $ret =[
                'code' => '0',
                'msg' => 'createAccount',
            ];
        } else {
            $ret =[
                'code' => $res['status'],
                'msg' => $res['error_desc'],
            ];
        }
        return $ret;
    }

    /**
     * 公用发送请求
     * @param $sendParams
     * @return array
     */
    public function send_require($sendParams){
        $params =  $this->encryptText(json_encode($sendParams),$this->desKey);
        $sign = hash('sha256', $params . $this->signKey);
        $data = array('merchant_code' => $this->merchant_code, 'params' => $params , 'sign' => $sign);
        $options = array(
            'http' => array(
                'header'  => "Content-type: application/x-www-form-urlencoded\r\n",
                'method'  => 'POST',
                'content' => http_build_query($data)
            )
        );
        $context  = stream_context_create($options);
        $result = file_get_contents($this->url, false, $context);
        //dump($result);
        return json_decode($result,true);
    }

    /**
     * 组建en json参数数组
     * @param $plainText
     * @param $key
     * @return string
     */
    function encryptText($plainText, $key) {;
        return openssl_encrypt($plainText,'DES-ECB',$key,0);
    }

    /**
     * 组建dec json参数数组
     * @param $encryptText
     * @param $key
     * @return string
     */
    function decryptText($encryptText, $key) {
        return openssl_decrypt($encryptText,'DES-ECB',$key,0);
    }



}