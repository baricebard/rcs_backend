<?php
/**
 * Created by PhpStorm.
 * User: Administrator
 * Date: 2018/11/30/030
 * Time: 2:01
 */

namespace app\test\controller;


use app\common\service\http\HttpClient;

//测试接口 pay/v1
class Zypay extends Common
{

    public function ws(){

        $http = new HttpClient();
        $param = ['abd'=>'xyz'];
        $res = $http->send_post_data('http://envelope.985z.com/test/zypay/nono',$param);

        dump($res);

        return $this->fetch();
    }

    public function nono(){
        dump($this->request->param());
        return 'omg nono';
    }

    //模拟支付平台异步通知
    public function simNotify(){

        $url = 'http://envelope.985z.com/pay/notify/zypay';

        $api = new \app\common\service\pay\driver\Zypay();

        $key = 'b82de4d4da0e20229d4586dd75f9cea5';

        $post_data = [
            'order_id' => '',
            'money' => 0.01,
            'out_order_id' => '15437584720192937984',
            'pay_type' => '',
            'rndstr' => time(),
        ];

        $post_data['sign'] = $api->sign($post_data,$key);

        $http = new HttpClient();

        dump($url);
        dump(http_build_query($post_data));

        $res = $http->send_post_data($url,$post_data);

        dump($res);

    }

    public function pay(){

        //echo 'test/zypay/pay';
        //dump($this->request->param());

        $merchant_id = '1786104';
        $key = '1f381f074ea1f608fb7fc95c06c00c90';


        $post_data = [
            'merchant_id' => $merchant_id,
            'amount' => 0.01,
            'channel_code' => 'zypay',
            'pay_type' => 'alipay',
            'notify_url' => 'http://envelope.985z.com/pay/notify',
            'return_url' => 'http://envelope.985z.com/pay/ret',
            'mer_order_id' => time().rand(10000,99999),
            'client_ip' => $this->request->ip(),
            'ts' => time(),
        ];

        $post_data['sign'] = $this->sign($post_data,$key);
        //dump($post_data);

        $http = new HttpClient(true);
        $res = $http->send_post_data('http://envelope.985z.com/pay/v1',$post_data);

        if(!$res){
            return "通道阻塞, 请联系客服";
        } else {
            $res = json_decode($res,true);
        }

        if($res['code']!='0'){
            return "支付通道错误, 请连同以下讯息，联系客服。<br>错误码:{$res['code']}, 讯息:{$res['msg']}";
            //return json($res);
        }

        if($res['type'] == 'link'){
            $this->redirect($res['data']);
        } else if($res['type'] == 'json'){
            return json($res);
        } else { //$res['type'] == 'html'
            return $res['data'];
        }
    }


    //产生签名
    private function sign($data,$key){

        ksort($data);
        //dump($data);

        $sign_str = implode($data).$key;

        //dump($sign_str);

        return md5($sign_str);

    }

    public function driver(){

        $driver = new \app\common\service\pay\driver\Zypay();
        //dump($driver);
    }

}