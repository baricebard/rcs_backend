<?php
/**
 * Created by PhpStorm.
 * User: Administrator
 * Date: 2018/11/30/030
 * Time: 0:38
 */

namespace app\common\service\pay\driver;


use app\common\service\http\HttpClient;
use app\common\service\Pay;
use app\common\service\pay\Driver;
use think\Session;

class Zypay extends Pay implements Driver
{
    /**
     * 获取驱动参数
     */
    public function getDriverParam()
    {

        return ['zypay_merid' => 'Zy商户号', 'zypay_key' => 'Zy密钥'];
    }

    /**
     * 驱动基本信息
     */
    public function driverInfo()
    {

        return ['driver_name' => 'Zy支付驱动', 'driver_class' => 'Zypay', 'driver_describe' => 'Zy支付', 'author' => 'Clara', 'version' => '1.0'];
    }

    /**
     * @param $order array 系统订单
     * @return array 返回值
     */
    public function pay($order)
    {
        //组合参数

        if(Session::has('channel')){
            $channel = Session::get('channel');
        } else {
            $channel = $this->modelPayAgentSetting->getInfo(['channel_code'=>$order['channel_code'],'merchant_id'=>$order['merchant_id']]);
        }

        //$system_channel_setting = Session::get('system_channel_setting');


        $post_data = [
            'merchantid' => $order['merchant_id'],
            'amount' => $order['amount'],
            'paytype' => strtoupper($order['pay_type']),
            //'notify_url' => $order['notify_url'],
            'notify_url' => 'http://env.shang.asia/pay/notify/zypay',
            'return_url' => $order['return_url'], //用订单号上面客户的跳转地址
            //'return_url' => 'http://env.shang.asia/pay/ret',
            'orderid' => $order['order_uid'],
            'client_ip' => $order['client_ip'],
        ];
        $post_data['sign'] = $this->sign($post_data,trim($channel['key']));

        //dump($post_data);
        //dump(http_build_query($post_data));

        $http = new HttpClient();
        $res = $http->send_post_data('http://anpay.shang.asia/xppayapi',$post_data);
        //dump($res);

        if($res){

            $order['request_feedback'] = $res;
            //dump($order);
            $this->modelPayOrder->setInfo($order);
            //dump($res);
            $ret_data = json_decode($res,true);
            //dump($ret_data);

            if($ret_data['code'] != '0'){
                return ['code'=> '1084453','msg'=>$ret_data['msg'],'data'=>$ret_data['data']?:''];
            }

            $ret = [
                'code' => '0',
                'msg' => '订单完成',
                'order_uid' => $order['order_uid'],
                'type' => 'link',
                'data' => "http://zypay.shang.asia/qr/pay.html?orderid={$ret_data['data']['orderid']}"
            ];

        } else {

            $ret = [
                'code' => '1084454',
                'msg' => '通道无回应, 请联系客服或稍後再试',
                'data' => $res
            ];
        }

        //dump($ret);
        return $ret;

    }

    /**
     * @param $order array 系统订单
     * @return array 返回值
     */
    public function pay2($order)
    {
        //组合参数

        if(Session::has('channel')){
            $channel = Session::get('channel');
        } else {
            $channel = $this->modelPayAgentSetting->getInfo(['channel_code'=>$order['channel_code'],'merchant_id'=>$order['merchant_id']]);
        }
        //$system_channel_setting = Session::get('system_channel_setting');

        $post_data = [
            'merchantid' => $order['merchant_id'],
            'amount' => $order['amount'],
            'paytype' => strtoupper($order['pay_type']),
            //'notify_url' => $order['notify_url'],
            'notify_url' => 'http://env.shang.asia/pay/notify/zypay',
            'return_url' => $order['return_url'], //用订单号上面客户的跳转地址
            //'return_url' => 'http://env.shang.asia/pay/ret',
            'orderid' => $order['order_uid'],
            'client_ip' => $order['client_ip'],
        ];
        $post_data['sign'] = $this->sign($post_data,trim($channel['key']));

        //dump($post_data);
        //dump(http_build_query($post_data));

        $http = new HttpClient();
        $url = 'http://anpay.shang.asia/pay/'.$order['pay_type'].'/pay';
        //dump($url);
        $res = $http->send_post_data($url,$post_data);
        //dump($res);

        if($res){

            $order['request_feedback'] = $res;
            //dump($order);
            $this->modelPayOrder->setInfo($order);
            //dump($res);
            $ret_data = json_decode($res,true);
            //dump($ret_data);

            if($ret_data['code'] != '0'){
                return ['code'=> '1084453','msg'=>$ret_data['msg'],'data'=>$ret_data['data']?:''];
            }

            $ret = [
                'code' => '0',
                'msg' => '订单完成',
                'order_uid' => $order['order_uid'],
                'channel_order_id' => $ret_data['data']['orderid'],
                'type' => 'link',
                'data' => "http://anpay.shang.asia/pay/alipay/cv/orderid/{$ret_data['data']['orderid']}"
            ];

        } else {

            $ret = [
                'code' => '1084454',
                'msg' => '通道无回应, 请联系客服或稍後再试',
                'data' => $res
            ];
        }

        //dump($ret);
        return $ret;

    }

    /**
     * 获取配置信息
     */
    public function config()
    {

        return $this->driverConfig('Yeepay');
    }



    /**
     * 获取订单号
     */
    public function getOrderSn()
    {

        if (!empty($_REQUEST['r6_Order'])) {

            return $_REQUEST['r6_Order'];
        }

        if (!empty($_GET['r6_Order'])) {

            return $_GET['r6_Order'];
        }

        return null;
    }

    /**
     * 支付通知处理
     */
    public function notify()
    {
        return false;
    }

    public function sign($data,$secret=''){
        $data = $this->removeEmpty($data);
        ksort($data);
        $str = '';
        foreach ($data as $k=>$v){
            if($str){
                $str = $str.$k.$v;
            }else{
                $str = $k.$v;
            }
        }

        //dump($str.$secret);
        return md5($str.$secret);
    }

    /**
     * 移除空值的key
     * @param $para
     * @return array
     * @author helei
     */
    private function removeEmpty($para) {
        $paraFilter = [];
        foreach ($para as $key=>$val){
            if ($val === '' || $val === null) {
                continue;
            } else {
                if (!is_array($para[$key])) {
                    $val = is_bool($para[$key]) ? $para[$key] : trim($para[$key]);
                }
                $paraFilter[$key] = $val;
            }
        }
        return $paraFilter;
    }

}