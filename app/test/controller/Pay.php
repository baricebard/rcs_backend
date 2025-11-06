<?php
/**
 * Created by PhpStorm.
 * User: Administrator
 * Date: 2018/12/6/006
 * Time: 13:36
 */

namespace app\test\controller;


use app\common\service\http\HttpClient;

//测试 支付 接口
class Pay extends Common
{

    public function withdraw(){


        $http = new HttpClient();

        $merchant_id = '15457496';
        $merchant_key = '90818340a04cf6a1c810046530854e24';
        $now_ts = time();

        $url = 'http://envelope.985z.com/pay/v1/withdraw';

        $sign_data = [
            'merchant_id' => $merchant_id,
            'mer_order_id' => $now_ts,
            'amount' => 100,
            'channel_code' => 'alterpay',
            'pay_type' => 'bank',
            'return_url' => 'http://localhost/pay/ret',
            'notify_url' => 'http://localhost/pay/notify/alterpay',
            'client_ip' => $this->request->ip(),
            'ts' => $now_ts
        ];

        $post_data = $sign_data;

        $post_data['sign'] = $this->sign($sign_data,$merchant_key);

        echo http_build_query($post_data);

        $res = $http->send_post_data($url,$post_data);

        dump($res);

    }

    //产生签名
    public function sign($data,$key){

        ksort($data);
        //dump($data);

        $sign_str = implode($data).$key;

        //dump($sign_str);

        return md5($sign_str);

    }

}