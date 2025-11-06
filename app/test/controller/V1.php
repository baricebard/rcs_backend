<?php
/**
 * Created by PhpStorm.
 * User: Administrator
 * Date: 2018/10/8/008
 * Time: 16:18
 */

namespace app\test\controller;


class V1 extends Common
{

    public function readyTransfer(){
        $data = [
            'action' => 'readyTransfer',
            'login_id' => 'test01',
            'amount' => 100,
            'ts' => time(),
        ];

        $ret = $this->send($data);
        return json($ret);


    }

    public function transfer(){

        $data = [
            'action' => 'transfer',
            'type' => 'in',
            //'login_id' => 'test01',
            'login_id' => 'tst1test02',
            'amount' => 100,
            'ref_id' => time(),
            'ts' => time(),
        ];

        $ret = $this->send($data);
        return json($ret);

    }

    public function forward(){
        $data = [
            'action' => 'forward',
            'login_id' => 'clara',
            'pwd' => '123456',
            'ts' => time(),
        ];

        $ret = $this->send($data);
        return json($ret);
    }

    public function getBalance(){
        $data = [
            'action' => 'getBalance',
            'login_id' => 'test01',
            'ts' => time(),
        ];

        $ret = $this->send($data);
        return json($ret);
    }


    public function registrar(){

        $data = [
            'action' => 'registrar',
            'login_id' => 'tst1test03',
            'pwd' => '123456',
            'nickname' => '测试员二号',
            'ts' => time()
        ];

        $ret = $this->send($data);

        return json($ret);
    }

    public function id(){
        $id_work = new \ob\IdWork();

        $id = $id_work->nextId();

        dump($id);
    }

    public function send($data){
        $site_id = '14faf765dc90443ab6a961c5afddc65c';

        $key = '473fd9358ba64c41a03be6b058ae24a3';
        $iv = 'bk1ui765849!!Ze)';

        //dump($data);

        ksort($data);
        $json_str = json_encode($data,JSON_UNESCAPED_UNICODE);

        //dump($this->Encrypt($json_str,$key,$iv));

        $post_data = [
            'site_id' => $site_id,
            'data' => urlencode($this->Encrypt($json_str,$key,$iv))
        ];

        //dump($this->Encrypt($json_str,$key,$iv));
        //dump($post_data);

        $http = new \http\HttpClient();
        $url = 'http://envelope.985z.com/v1';
        $url_get = $url.'?'.http_build_query($post_data);
        $res = $http->send_post_data($url,$post_data);
        //dump($url_get);
        //$res = $http->fetch_url($url_get);
        //dump($res);

        $ret_data = json_decode($res);

        return $ret_data;

    }

    public function Encrypt($string, $key, $iv) {
        return openssl_encrypt($string, "aes256", $key, false, $iv);
    }

    // function decrypt with aes 256
    public function Decrypt($string, $key, $iv) {
        return openssl_decrypt($string, "aes256", $key, false, $iv);
    }

}