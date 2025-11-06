<?php
/**
 * Created by PhpStorm.
 * User: Administrator
 * Date: 2018/12/23/023
 * Time: 22:00
 */

namespace app\test\controller;


use app\common\service\http\HttpClient;
use ob\IdWork;

//测试 代付 alterpay
class Alterpay extends Common
{

    var $uid = 25;
    var $url = "http://gt.xiangyeyuang.com/baas/dfxt/myapi/reqTKMoneyApi";
    var $pwd = '123456';
    var $notify_url = 'http://env.shang.asia/pay/notify/alter';

    public function getOrder(){
        $url = 'http://gt.xiangyeyuang.com//baas/dfxt/wappay/ccqry.php';

        $http = new HttpClient();

        $post_data = [
            'uid' => $this->uid,
            'type' => 2,    //提现订单2
            'trid' => '32765',//$param['trid'], //32765
            'c_trade_no' => '1545634107',//$param['order_uid'],
            'c_timestamp' => time()
        ];

        $post_data['chksum'] = md5($post_data['uid'].$post_data['type'].$this->pwd.$post_data['trid'].$post_data['c_trade_no'].$post_data['c_timestamp']);
        dump($post_data);


        $res = $http->fetch_url($url.'?'.http_build_query($post_data));


        dump($res);
    }


    public function alter(){


        $url = "http://gt.xiangyeyuang.com/baas/dfxt/myapi/reqTKMoneyApi";

        $http= new HttpClient();


        $id_work = new IdWork();

        $post_data = [
            'uid' => 4, //25
            'type' => 3,
            'total_amount' => 100,
            'c_trade_no' => $id_work->nextId(),
            'c_timestamp' => time(),
            'tradAccount' => '6227001935220255630',
            'InAcctName' => '吾春喜',
        ];

        $chk_data = $post_data;
        $chk_data['password'] = 'kaixin123'; //123456
        $post_data['chksum'] = $this->chkSum($chk_data);
        $post_data['nodeurl'] = 'http://localhost/notify';

        //$res = $http->send_post_data($url,$post_data);
        $param = http_build_query($post_data);
        echo $url.'?'.$param;
        $res = $http->fetch_url($url.'?'.$param);


        dump($res);
    }

    private function chkSum($data){
        $str = '';

        $str = $data['uid'].$data['type'].$data['total_amount'].$data['password'].$data['c_trade_no'].$data['c_timestamp'].$data['tradAccount'];

        dump($str);
        $md5_str = md5($str);
        dump($md5_str);

        return $md5_str;
    }

    public function index(){
        return 'alter pay';
    }

}