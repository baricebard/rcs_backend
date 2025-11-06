<?php
/**
 * Created by PhpStorm.
 * User: Administrator
 * Date: 2019/1/9/009
 * Time: 17:43
 */

namespace app\common\logic;


use app\common\service\http\HttpClient;

class PayV2 extends LogicBase
{

    //local
    //var $url = 'http://envelope.985z.com/pay/v2/cashier';
    //var $notify_url = 'http://envelope.985z.com/envelope/notify/alterpay';
    //var $return_url = 'http://envelope.985z.com/envelope/pay/ret';

    //
    var $url = 'http://env.shang.asia/pay/v2/cashier';
    var $notify_url = 'http://env.shang.asia/envelope/notify/alterpay';
    var $return_url = 'http://env.shang.asia/envelope/pay/ret';

    public function cashier($merchant_id,$amount,$channel_code,$pay_type,$mer_order_id,$client_ip,$bank_name='',$bank_account='',$bank_username='',$key){

        if($amount > 0){
            $order_type = 'deposit';
        } else if($amount < 0){
            $order_type = 'withdraw';
        } else {
            return ['code' => '999999','msg'=>'金额'];
        }

        $post_data = [
            'merchant_id' => $merchant_id,
            'order_type' => $order_type,
            'amount' => $amount,
            'channel_code' => $channel_code,
            'pay_type' => $pay_type,
            'mer_order_id' => $mer_order_id,
            'notify_url' => $this->notify_url,
            'return_url' => $this->return_url,
            'client_ip' => $client_ip,
            'ts' => (string)time(),
            'bank_name' => $bank_name,
            'bank_account' => $bank_account,
            'bank_username' => $bank_username
        ];

        $post_data['sign'] = $this->sign($post_data,$key);

        $http = new HttpClient();
        $cashier_res = $http->send_post_data($this->url,$post_data);

        //dump($cashier_res);
        if(empty($cashier_res)){
            return [
                'code'=>'9999990',
                'msg'=>'支付网关未回复',
                'data' => [
                    'url' => $this->url,
                    'query_string'=> http_build_query($post_data)
                ]
            ];
        }

        $cashier_res = json_decode($cashier_res,true);
        //dump($cashier_res);

        if( $cashier_res['code'] == '0'){
            $ret = ['code'=>'0','msg'=>'请求完成'];
        } else {


            $ret = $cashier_res;
            $ret['url'] = $this->url;
            $ret['query_string']= http_build_query($post_data);
        }

        return $ret;

    }

    public function notify($param){

        $ret = [
            'code' => '0',
            'msg' => 'test param',
            'data' => $param
        ];
        return $ret;
    }

    public function sign($data,$key){
        //过滤空值
        $data = array_filter($data, function($value) { return $value !== ''; });
        ksort($data);
        //dump($data);

        $data = array_merge($data,['key'=>$key]);

        $json_str = json_encode($data);
        //var_dump($json_str) ;

        return md5($json_str);
    }
}