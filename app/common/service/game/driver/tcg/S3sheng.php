<?php
/**
 * Created by PhpStorm.
 * User: andy
 * Date: 2018/3/21
 * Time: 15:53
 */

namespace app\common\service\game\driver\tcg;

use app\common\service\http\HttpClient;

class S3sheng
{

    public $base_url = 'http://hcmacc.sapi99.com';

    public $prefix = 'cam';
    public $access = 'YG37waHHFr';

    public $site = 'http://hcmo36.uv128.com';

    public $http ;
    public function __construct()
    {
        $this->http = new HttpClient();
    }

    //即时注单
    public function getOrderList($tid=0){
        //{action key}/{prefix code}/{language id}/{page}/{request tid}

        $language = 2;
        $page = 1;

        $ret = ['code'=>'0','msg'=>'getOrderList','data'=>[]];

        do{
            $action_key = 'GET_INSTANT_DATA';
            $token_res = $this->getToken($action_key);

            if(empty($token_res->token)){
                return $token_res;
            }

            $url = "{$this->base_url}/{$action_key}/{$this->prefix}/{$language}/{$page}/{$tid}";

            $http = new HttpClient();
            $http->set_headers(["token:{$token_res->token}"]);
            $res = $http->fetch_url($url);

            $res = simplexml_load_string($res);

            for($index = 1;$index<=(integer)$res->current_page->total_wager;$index++){
                $normal_item = 'normal_wager_'.$index;
                if(isset($res->info->normal_wager->$normal_item)){
                    array_push($ret['data'],$this->wager2Arr($res->info->normal_wager->$normal_item));
                }

                $parlay_item = 'parlay_wager_'.$index;
                //dump('is_parlay:'.isset($res->info->parlay_wager->$parlay_item));
                if(isset($res->info->parlay_wager->$parlay_item)){
                    //dump('===parlay');
                    //dump($this->wager2Arr($res->info->parlay_wager->$parlay_item));
                    $wager = $this->wager2Arr($res->info->parlay_wager->$parlay_item);

                    $wager['p_detail'] = [];
                    $p_index = 1;
                    $p_wager = 'p_wager_'.$p_index;
                    //dump(isset($res->info->parlay_wager->$parlay_item->p_detail->$p_wager));
                    while(isset($res->info->parlay_wager->$parlay_item->p_detail->$p_wager)){

                        array_push($wager['p_detail'],$this->wager2Arr($res->info->parlay_wager->$parlay_item->p_detail->$p_wager));
                        $p_index +=1;
                        $p_wager = 'p_wager_'.$p_index;
                    }
                    //dump($wager);
                    array_push($ret['data'],$wager);
                }
            }

            if(isset($res->all_page->total_page) && $page < (integer)$res->all_page->total_page ){
                $page +=1;
                continue;
            } else {
                $page = 1;
            }

            if(isset($res->search_data->latest_tid)){
                $tid = ((integer)$res->search_data->latest_tid) + 1;
            }

        }while( isset($res->search_data->latest_tid) && $tid < (integer)$res->search_data->latest_tid );

        return $ret;
    }

    public function getOrderDate($date_ts,$account='null'){
        //{action key}/{prefix code}/{language id}/{page}/{startdate}/{enddate}/{prefix code + account code}


        $language = 2;
        $page = 1;
        $ret = ['err'=>1,'msg'=>'getOrderList','data'=>[]];

        do{
            $action_key = 'GET_TRANSACTION_DATA';
            $token_res = $this->getToken($action_key);

            if(empty($token_res->token)){
                return $token_res;
            }

            $startdate = date('Ymd_000000',$date_ts);
            $enddate = date('Ymd_235959',$date_ts);

            $url = "{$this->base_url}/{$action_key}/{$this->prefix}/{$language}/{$page}/{$startdate}/{$enddate}/{$account}";

            $http = new HttpClient();
            $http->set_headers(["token:{$token_res->token}"]);
            $res = $http->fetch_url($url);

            $res = simplexml_load_string($res);

            for($index = 1;$index<=(integer)$res->current_page->total_wager;$index++){

                $normal_item = 'normal_wager_'.$index;
                if(isset($res->info->normal_wager->$normal_item)){
                    array_push($ret['data'],$this->wager2Arr($res->info->normal_wager->$normal_item));
                }

                $parlay_item = 'parlay_wager_'.$index;
                if(isset($res->info->normal_wager->$parlay_item)){

                }
            }

            $page +=1 ;

        }while(isset($res->all_page->total_page) && $page < (integer)$res->all_page->total_page );



        return $res;
    }

    private function wager2Arr($xml){
        //dump('xml2Arr');
        //$tmp_item = $xml[0];
        //dump($tmp_item);
        //dump($xml);
        $arr = [];
        foreach($xml[0] as $key => $val){
            //dump($key);
            $arr[$key] = (string)$val;
        }
        //dump($arr);

        return $arr;
    }

    public function deposit($account,$amount,$trans_id){
        //{action key}/{prefix code}/{transaction action id}/{prefix code + account code}/{currency code}/{amount}
        $action_key = 'GET_DEPOSIT';

        $token_res = $this->getToken($action_key);
        if(empty($token_res->token)){
            return $token_res;
        }
        //dump($token);

        $currency = 'RMB';

        $url = "{$this->base_url}/{$action_key}/{$this->prefix}/{$trans_id}/{$account}/{$currency}/{$amount}";

        $http = new HttpClient();
        $http->set_headers(["token:{$token_res->token}"]);
        //dump($url);

        //dump(curl_setopt($http->ch, CURLINFO_HEADER_OUT, true));
        $res = $http->fetch_url($url);

        //dump(curl_getinfo($http->ch));

        $res = simplexml_load_string($res);
        /*
        object(SimpleXMLElement)#29 (8) {
          ["key"] => string(13) "R_GET_DEPOSIT"
          ["transaction_id"] => string(20) "e6b65ed17808401db8c2"
          ["ledger_id"] => string(7) "9448109"
          ["account_code"] => string(11) "camtst10001"
          ["currency_code"] => string(3) "RMB"
          ["insert_amount"] => string(3) "100"
          ["total_amount"] => string(3) "100"
          ["type"] => string(7) "success"
        }
         */

        return $res;
    }

    public function withdraw($account,$amount,$trans_id){
        //{action key}/{prefix code}/{transaction action id}/{prefix code + account code}/{currency code}/{amount}
        $action_key = 'GET_WITHDRAW';

        $token_res = $this->getToken($action_key);
        if(empty($token_res->token)){
            return $token_res;
        }
        //dump($token);

        $currency = 'RMB';

        $url = "{$this->base_url}/{$action_key}/{$this->prefix}/{$trans_id}/{$account}/{$currency}/{$amount}";

        $http = new HttpClient();
        $http->set_headers(["token:{$token_res->token}"]);
        //dump($url);
        $res = $http->fetch_url($url);
        $res = simplexml_load_string($res);

        /*
        object(SimpleXMLElement)#29 (8) {
          ["key"] => string(14) "R_GET_WITHDRAW"
          ["transaction_id"] => string(20) "6683b0b827e34d029af2"
          ["ledger_id"] => string(7) "9448132"
          ["account_code"] => string(11) "camtst10001"
          ["currency_code"] => string(3) "RMB"
          ["insert_amount"] => string(3) "100"
          ["total_amount"] => string(1) "0"
          ["type"] => string(7) "success"
        }
         */

        return $res;


    }

    public function getBalance($account){
        //{action key}/{prefix code}/{prefix code + account code}
        $action_key = 'GET_CCL';

        $token_res = $this->getToken($action_key);
        if(empty($token_res->token)){
            return $token_res;
        }

        $url ="{$this->base_url}/{$action_key}/{$this->prefix}/{$account}";
        $http = new HttpClient();
        $http->set_headers(["token:{$token_res->token}"]);

        $res = $http->fetch_url($url);
        $res = simplexml_load_string($res);

        return $res;
    }

    //踢出
    public function kick($login_id){
        //{action key}/{prefix code}/{action}/{prefix code + member code}
        $action_key = 'GET_KICK_USER';
        $token_res = $this->getToken($action_key);

        if(empty($token_res->token)){
            return $token_res;
        }

        $action = 2 ;   //1全部会员 2指定会员

        $url = "{$this->base_url}/{$action_key}/{$this->prefix}/{$action}/{$login_id}";

        $http = new HttpClient();
        $http->set_headers(["token:{$token_res->token}"]);
        $res = $http->fetch_url($url);

        $res = simplexml_load_string($res);

        return $res;

    }


    public function login($login_id,$user_name=null){
        //{action key}/{prefix code}/{prefix code + account code}/{currency code}/{username}
        $action_key = 'ACCESS_KEY';

        $token_res = $this->getToken($action_key);

        if(empty($token_res->token)){
            return $token_res;
        }

        $currency_code = 'RMB';

        $url = "{$this->base_url}/{$action_key}/{$this->prefix}/{$login_id}/{$currency_code}";

        if(!empty($user_name)){
            $user_name = urlencode($user_name);
            $url .= "/{$user_name}";
        }

        //dump($url);

        $http = new HttpClient();
        $http->set_headers(["token:{$token_res->token}"]);
        //dump(curl_setopt($http->ch, CURLINFO_HEADER_OUT, true));

        $res = $http->fetch_url($url);
        //dump(curl_getinfo($http->ch));

        $res = simplexml_load_string($res);

        return $res;

    }

    public function getToken($func_name){
        //{action key}/{prefix code}/{function name}
        $http = new HttpClient();
        $http->set_headers(["passkey:{$this->access}"]);
        $action_key = 'GET_TOKEN';
        $url = "{$this->base_url}/{$action_key}/{$this->prefix}/${func_name}";

        $res = $http->fetch_url($url);

        $res = simplexml_load_string($res);

        return $res;
    }
}