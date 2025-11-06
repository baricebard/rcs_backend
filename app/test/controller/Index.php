<?php
/**
 * Created by PhpStorm.
 * User: Administrator
 * Date: 2018/6/21/021
 * Time: 22:35
 */

namespace app\test\controller;

use app\common\service\http\HttpClient;
use think\Cache;
use think\Session;

class Index extends Common
{

    public function testSign(){

        //dump($this->param);

        echo 'step1:source data';
        $data = [
            'merchant_id' => "1234567890123",
            'mer_order_id' => 'order_id191225665144',
            'bank_username' => '许大功',
            'amount' => "1234567890.1234"
        ];

        //$data = array_merge($data,$this->param);

        dump($data);

        echo 'step2:filter empty';
        $data = array_filter($data, function($value) { return $value !== ''; });
        dump($data);

        //dump(http_build_query($data));

        echo 'step3.1:sort by column';
        ksort($data);
        dump($data);

        echo 'step3.2:add "key" column';
        $data = array_merge($data,['key'=>'ace679b5efe7f62872a976c7b43069ae']);
        dump($data);


        echo 'step4:json encode';
        $json_str = json_encode($data);
        dump($json_str);

        echo 'step5:sign';
        $sign = md5($json_str);
        dump($sign);

        echo 'verify data';
        dump(json_decode($json_str,true));
    }



    public function dec(){

        $prefix = strtotime(date('Y-01-01'));
        dump($prefix);
        dump(uniqid());

        $uid = 1;
        $in = '9'.$uid;

        dump(str_pad($in,8,time(),STR_PAD_LEFT));

        return $this->fetch();
    }

    public function v7(){
        $url = 'http://oauth.ukafu.com/auth/7.html';

        $http = new HttpClient();
        $http->set_responser_header(true);
        $res = $http->fetch_url($url);

        dump($http->get_header());
        dump($res);

    }

    public function step1(){

        echo 'start pay';

        $rnd_str = date('Ymd').rand('10000000','99999999');
        $pay_post_data = [
            'bb' => '1.0',  //版本
            'ddh' => $rnd_str,    //订单号
            'je' => '0.01',  //金额
            'zftd' => 'bufzfb', //个人支付宝
            //'ybtz' => "https://huasheng1668.com/demo/php/notify.php",
            //"tbtz" => "https://huasheng1668.com/demo/php/return.php",
            'ddmc' => '订单名称', //
            'ddbz' => '订单备注',    //
        ];

        $http = new HttpClient();
        $headers = [
            'X-Apple-Tz: 0',
            'X-Apple-Store-Front: 143444,12',
            'Accept: text/html,application/xhtml+xml,application/xml;q=0.9,*/*;q=0.8',
            'Accept-Encoding: gzip, deflate',
            'Accept-Language: en-US,en;q=0.5',
            'Cache-Control: no-cache',
            'Content-Type: application/x-www-form-urlencoded; charset=utf-8',
            'Host: www.example.com',
            'Referer: http://www.example.com/index.php', //Your referrer address
            'User-Agent: Mozilla/5.0 (X11; Ubuntu; Linux i686; rv:28.0) Gecko/20100101 Firefox/28.0',
            'X-MicrosoftAjax: Delta=true'
        ];
        //$http->set_headers($headers);

        $pay_url = 'https://huasheng1668.com/demo/php/pay.php';


        dump($pay_post_data);
        dump(http_build_query($pay_post_data));

        $pay_res = $http->send_post_data($pay_url,$pay_post_data);

        dump($pay_res);


        echo 'to API';

        $tmp_sign_str = explode('<input type="hidden" name="sign" value="',$pay_res);
        $sign = substr($tmp_sign_str[1],0,32);
        $api_url = 'https://huasheng1668.com/pay/api.php';

        $api_post_data = [
            "bb" =>"1.0",
            "shid" =>"10001",
            "ddh" =>$pay_post_data['ddh'],
            "je" =>"0.01",
            "zftd" =>"bufzfb",
            "ybtz" =>"https://huasheng1668.com/demo/php/notify.php",
            "tbtz" =>"https://huasheng1668.com/demo/php/return.php",
            "ddmc" =>"订单名称",
            "ddbz" =>"订单备注",
            "sign" =>$sign,
        ];

        dump($api_post_data);
        dump(http_build_query($api_post_data));

        $api_res = $http->send_post_data($api_url,$api_post_data);

        dump($api_res);


        echo 'to BUF';

        $buf_url = 'https://z.bufpay.com/api/pay/131?version=2';

        $name_str =  explode('<input type="hidden" name="name" value="',$api_res);
        $pay_type_str =  explode('<input type="hidden" name="pay_type" value="',$api_res);
        $price_str =  explode('<input type="hidden" name="price" value="',$api_res);
        $order_id_str = explode('<input type="hidden" name="order_id" value="',$api_res);
        $order_uid_str = explode('<input type="hidden" name="order_uid" value="',$api_res);
        $notify_str = explode('<input type="hidden" name="notify_url" value="',$api_res);
        $return_str = explode('<input type="hidden" name="return_url" value="',$api_res);
        $sign_str = explode('<input type="hidden" name="sign" value="',$api_res);


        $buf_post_data = [
            'name' => substr($name_str[1],0,strpos($name_str[1],'"')),
            'pay_type'=> substr($pay_type_str[1],0,strpos($pay_type_str[1],'"')),
            'price'=> substr($price_str[1],0,strpos($price_str[1],'"')),
            'order_id'=> substr($order_id_str[1],0,strpos($order_id_str[1],'"')),
            'order_uid'=> substr($order_uid_str[1],0,strpos($order_uid_str[1],'"')),
            'notify_url'=>substr($notify_str[1],0,strpos($notify_str[1],'"')),
            'return_url' => substr($return_str[1],0,strpos($return_str[1],'"')),
            'sign' => substr($sign_str[1],0,strpos($sign_str[1],'"'))
        ];


        dump($buf_post_data);

        dump(http_build_query($buf_post_data));
        $http->set_headers($headers);

        $buf_res = $http->send_post_data($buf_url,$buf_post_data);

        dump($buf_res);

    }

    public function ex(){

        dump($this->param);
        $arr = ['abc'=>111,'def'=>222];
        dump(implode(',',$arr));

        dump(md5('17700212100.00CaqbIGpvP44q9TgZy3KitkYKxDnrnWvF'));
        dump(md5('10127.0.0.1178890231540896457alipayace679b5efe7f62872a976c7b43069ae'));
    }

    public function cacheD(){

        Cache::tag('env_lock')->set('aa','123');
        dump(Cache::get('env_lock'));

        echo 'aa';
        dump(Cache::has('aa'));
        dump(Cache::get('aa'));

        Cache::rm('aa');
        dump(Cache::has('aa'));

        dump(Cache::get('aa'));

        echo 'tag';
        Cache::tag('env_lock')->set('aa','123');
        dump(Cache::get('aa'));
        Cache::clear('env_lock');
        dump(Cache::has('aa'));
        dump(Cache::get('aa'));


        return ;
    }

    public function calcFace(){

        $score = rand(1,1000000000)/10000;
        dump($score);

        $face = str_pad(substr($score,strpos($score,'.')+1,2),2,'0');
        dump($face);

        $value_table = [

        ];
    }

    public function showMd5(){

        //'0f883ad5b7d69a88d5f98e2248557c49'
        $input = $this->param['input'];

        dump($input);

        dump(data_md5_key($input));
    }

    public function getReport(){
        $this->logicIndex->getReport();
    }

    public function testRed(){
        $this->redirect('http://chat.shang.asia');
    }

    public function testRand(){

        $remain_score = 100;
        $remain_size = 100;

        function r(&$remain_score,$remain_size){
            //dump('in');

            if($remain_size ==1 ){
                $money = $remain_score;
            } else {
                $min = 0.01;
                $max = ($remain_score / $remain_size * 2) - $min;
                //dump($remain_score);
                //dump($max);

                $money = round($min + mt_rand()/mt_getrandmax() * ($max - $min),2);
            }

            $remain_score -= $money;

            return $money;
        }


        $ret = [];
        for($remain_size ;$remain_size>0;$remain_size--){

            $money = r($remain_score,$remain_size);
            dump($money);
            array_push($ret,$money);

        }

        echo 'recalcu';

        $total = 0;
        foreach ($ret as $money){
            $total+= $money;
            dump($total);
        }


    }


    public function testEmpty(){
        $test = false;

        dump(empty($test));

    }

    public function testList(){
        $res = $this->logicIndex->getChatMsg();
        dump($res);
    }

    public function getUuid(){
        dump(genUuid());

        dump($_SERVER['PHP_SELF']);

        $time = mktime(0, 0, 0, date('m'), date('d'), date('Y'));
        dump($time);
        dump(strtotime('today'));
        dump(time()-$time);

        dump(ROOT_PATH);

        dump(Session::get('user'));

        $str = '&lt;div class=&quot;message-wrap&quot;&gt;&lt;div class=&quot;redbag-info1&quot;&gt;&lt;p style=&quot;color:#333;&quot;&gt;jasony 领取了 &lt;span style=&quot;color:red;&quot;&gt;jasony&lt;/span&gt; 的红包获得 &lt;span style=&quot;color:red;&quot;&gt;100元&lt;/span&gt;&lt;/p&gt;&lt;/div&gt;&lt;div class=&quot;clear&quot;&gt;&lt;/div&gt;&lt;/div&gt;';

        dump(html_entity_decode($str));

        dump(empty(0));

        dump(strtotime('-2 day'));
        dump(strtotime('-1 day'));

    }

    public function testReal()
    {

        $task_config = \think\Db::name('task_config')->where('config_id', '=', 1)->find();

        $task = [
            'user_id' => 1,
            'task_name' => date('m-d', time()) . $task_config['task_name'],
            'start_time' => time(),
            'reward_type' => 'score',
            'reward_amount' => 10.6,
            'config_id' => $task_config['config_id'],
            'require_type' => $task_config['require_type'],
            'require_amount' => $task_config['require_amount']
        ];

        //
        $task['task_id'] = \think\Db::name('task')->insertGetId($task);

        //\think\Db::execute( "INSERT INTO rei_task (user_id , task_name , start_time , reward_type , reward_amount , config_id , require_type , require_amount) VALUES (1 , '10-13推荐奖金-直推' , 1476348482 , 'score' , 10.6 , 1 , 'contend' , 30)");
    }

    /**
     * 假装 login 完成
     * @throws
     */
    public function simLogin()
    {
        echo 'simLogin</br>';
        $user = model('user')->where(['id' => 1])->find()->toArray();
        \think\Session::set('user', $user);
        //dump(\think\Session::get('user'));
    }

    public function testAddTask()
    {
        $id = $this->request->param('id');

        $user = \think\Db::name('user')->where('id', '=', $id)->find();
        if (empty($user)) {
            return 'no user';
        }
        dump($user);
        $link = \app\envelope\logic\Task::addTask($user, 'score', 100);
        dump($link);
    }

    public function testSaveLink()
    {
        //$user = \think\Session::get('user');
        $id = $this->request->param('id');

        $user = \think\Db::name('user')->where('id', '=', $id)->find();

        if (empty($user)) {
            return 'no user';
        }
        dump($user);
        $link = saveLink($user);
        dump($link);
    }

    public function intro(){

        $key = '9453';
        $iv = '1234567890123456';

        $intro = [
            'room_id' => '123',//32位
            'user_id' => '888'
        ];

        $res = urlencode(openssl_encrypt(json_encode($intro),'aes256',$key,false,$iv));

        dump($res);

        $dec = openssl_decrypt(urldecode($res),'aes256',$key,false,$iv);

        dump(json_decode($dec,true));



    }

    public function testCC()
    {

        $total = \think\Db::name('user')->sum('share');
        dump($total);

        $cc = \think\Db::name('user')->count('share');
        dump($cc);

        $avg = \think\Db::name('user')->avg('share');
        dump($avg);

        $max = \think\Db::name('user')->avg('share');
        dump($max);


    }

    public function testDay()
    {

        $ts1 = strtotime('-1 day');
        echo '-1 day :' . $ts1 . '<br>';
        echo date('Y-m-d H:i:s', $ts1) . '<br>';

        $ts2 = strtotime('now');
        echo 'now :' . $ts2 . '<br>';
        echo date('Y-m-d H:i:s', $ts2) . '<br>';

        $ts3 = strtotime('+1 day');
        echo '+1 day :' . $ts3 . '<br>';
        echo date('Y-m-d H:i:s', $ts3) . '<br>';

        $ts4 = strtotime('tomorrow');
        echo 'tomorrow :' . $ts4 . '<br>';
        echo date('Y-m-d H:i:s', $ts4) . '<br>';

        $ts5 = strtotime('today');
        echo 'today :' . $ts5 . '<br>';
        echo date('Y-m-d H:i:s', $ts5) . '<br>';

        echo date('Y-m-d H:i:s', $ts1) . '<br>';
        echo date('Y-m-d H:i:s', $ts2) . '<br>';
        echo date('Y-m-d H:i:s', $ts3) . '<br>';
        echo date('Y-m-d H:i:s', $ts4) . '<br>';
    }
}