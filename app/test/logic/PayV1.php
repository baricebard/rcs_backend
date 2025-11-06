<?php
/**
 * Created by PhpStorm.
 * User: Administrator
 * Date: 2018/12/30/030
 * Time: 17:53
 */

namespace app\test\logic;

use app\common\service\http\HttpClient;

class PayV1 extends Common
{

    public function getOrder($param){

        $notify_url = 'http://envelope.985z.com/pay/notify/alterpay';

        $post_data = [
            'order_uid' => $param['order_uid'],
            'merchant_id' => $param['merchant_id']
        ];

        $http = new HttpClient(false);
        $res = $http->send_post_data('http://envelope.985z.com/pay/v1/getorder',$post_data);
        //dump($res);

        return $res;
    }


    public function simAlterpayNotify(){

        $url = 'http://envelope.985z.com/pay/notify/alterpay';

        //$api = new \app\common\service\pay\driver\Zypay();

        $order_id =79;
        $api = new \app\pay\logic\Alterpay();

        $order = $this->modelPayOrder->getInfo(['id'=>$order_id]);

        //dump($order);

        $post_data = [
            'type' => 3,
            'c_trade_no' => $order['order_uid'],
            'result' => 4
        ];

        $http = new HttpClient();

        $query_param = http_build_query($post_data);

        //dump($url);
        //dump($query_param);

        //$res = $http->send_post_data($url,$post_data);

        $res = $http->fetch_url($url.'?'.$query_param);

        //dump($res);

        return $res;

    }

}