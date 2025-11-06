<?php
/**
 * Created by PhpStorm.
 * User: yhz
 * Date: 2017-11-26
 * Time: 17:10
 */
namespace app\common\service\game\driver\cq9;

class GameBoy
{
    //測試
    //private static $game_url='https://api.cqgame.games';//密钥
    //private static $authorization='eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyaWQiOiI1YTFiY2UzZTIzNTUyYTAwMDE5ZDNmMGEiLCJhY2NvdW50Ijoia20iLCJvd25lciI6IjVhMWJjZTNlMjM1NTJhMDAwMTlkM2YwYSIsInBhcmVudCI6InNlbGYiLCJjdXJyZW5jeSI6IkNOWSIsImp0aSI6IjM1MjkwOTY4NiIsImlhdCI6MTUxMTc3MTcxMCwiaXNzIjoiQ3lwcmVzcyIsInN1YiI6IlNTVG9rZW4ifQ.HLDJ6pOWoQDryjlimiatqa6AEAuR3f2Ve5io5QNC5FQ';//密钥
    private static $content_Type='application/x-www-form-urlencoded';
    //正试
    private static $game_url='https://api.cqgame.cc';//密钥
    private static $authorization='eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyaWQiOiI1YTY2Y2FhYzdmYmYwNTAwMDFiZTZmNmEiLCJhY2NvdW50Ijoia21pODgiLCJvd25lciI6IjVhNjZjYWFjN2ZiZjA1MDAwMWJlNmY2YSIsInBhcmVudCI6InNlbGYiLCJjdXJyZW5jeSI6IkNOWSIsImp0aSI6IjM0NTk2NDYxOCIsImlhdCI6MTUxNjY4NTk5NiwiaXNzIjoiQ3lwcmVzcyIsInN1YiI6IlNTVG9rZW4ifQ.iZRi3J5rw0FQGML2EIZcGJMgu9eLiofG6WMRMGzfJ2Y';



    /***
     * 取得時戳
     * URL: /gameboy/ping
     * Method: GET
     * @return mixed
     */
    public function ping()
    {
        return self::send(self::$game_url."/gameboy/ping",'','GET');
    }
    /**
     * Player登入
     * URL: /gameboy/player/login
     * Method: POST
     * @param $account //账号
     * @param $password //密码
     * @return mixed
     */
    public function login($account,$password)
    {
        $data = array();
        $data['account'] = $account;
        $data['password'] = $password;

        $res = json_decode(self::send(self::$game_url.'/gameboy/player/login',$data,'POST'),true);

        return $res;
    }
    /***
     * 建立 Player
     * URL: /gameboy/player
     * Method: POST
     * @param $account //账号
     * @param $password //密码
     * @param $nickname //别名
     * @return mixed
     */
    public function createAccount($account,$password,$nickname)
    {
        $data = array();
        $data['account'] = $account;
        $data['password'] = $password;
        $data['nickname'] = $nickname;
        $res =  json_decode(self::send(self::$game_url.'/gameboy/player',$data,'POST'),true);

        if($res['status']['code'] == 0){
            $ret = [
                'code' => 0,
                'msg' => 'success',
                'data' => $res['data']
            ];
        } else {
            $ret = [
                'code' => $res['status']['code'],
                'msg' => $res['status']['message'],
            ];
        }

        return $ret;
    }
    /***
     *  取得遊戲連結
     * @param $usertoken    //玩家認證Token
     * @param $gamehall     //遊戲廠商
     * @param $gamecode     //遊戲代碼
     * @param $gameplat     //遊戲平台，請填入 web 或 mobile  預設值為web
     * @param $lang         //語言代碼 ，目前提供 zh-cn ,en , th
     * @return array
     */
    public function playerGamelink($usertoken,$gamehall,$gamecode,$gameplat='web',$lang='zh-cn')
    {
        $data = array();
        $data['usertoken'] = $usertoken;
        $data['gamehall'] = $gamehall;
        $data['gamecode'] = $gamecode;
        $data['gameplat'] = $gameplat;
        $data['lang'] = $lang;
        $res = json_decode(self::send(self::$game_url.'/gameboy/player/gamelink',$data,'POST'),true);

        if($res['status']['code'] == 0){
            $ret = [
                'err' => 1,
                'msg' => 'success',
                'data' => $res['data']
            ];
        } else {
            $ret = [
                'err' => -$res['status']['code'],
                'msg' => $res['status']['message'],
            ];
        }
        return $ret;

    }
    /***
     * 取款
     * @param $account      //玩家帳號
     * @param $mtcode       //交易代碼，格式請參考API規範 交易代碼為自行產生的唯一代碼(不可含特殊字元)，建議可使用UUID
     * @param $amount       //金額
     * @return array
     */
    public function withdraw($account,$amount,$mtcode)
    {

        $data = array();
        $data['account'] = $account;
        $data['mtcode'] = $mtcode;
        $data['amount'] = $amount;
        $data['eventTime'] = $this->createTime();
        $res =  json_decode(self::send(self::$game_url.'/gameboy/player/withdraw',$data,'POST'),true);
        if($res['status']['code'] == 0){
            $ret = [
                'code' => '0',
                'msg' => 'success',
                'data' => $res['data']['balance']
            ];

        } else {
            $ret = [
                'code' => $res['status']['code'],
                'msg' => $res['status']['message'],
            ];
        }
        return $ret;
    }
    /***
     * 存款
     * URL: /gameboy/player/deposit
     * Method: POST
     * @param $account      //玩家帳號
     * @param $mtcode       //交易代碼，格式請參考API規範 交易代碼為自行產生的唯一代碼(不可含特殊字元)，建議可使用UUID
     * @param $amount       //金額
     * @return array
     */
    public function deposit($account,$amount,$mtcode)
    {
        $data = array();
        $data['account'] = $account;
        $data['amount'] = $amount;
        $data['mtcode'] = $mtcode;
        $data['eventTime'] = $this->createTime();
        $res = json_decode(self::send(self::$game_url.'/gameboy/player/deposit',$data,'POST'),true);

        //dump($res);
        if($res['status']['code'] == 0){

            $ret = [
                'code' => '0',
                'msg' => 'deposit',
                'data' => $res['data']['balance']
            ];

        } else {
            $ret = [
                'code' => $res['status']['code'],
                'msg' => $res['status']['message'],
            ];
        }
        return $ret;
    }
    /***
     * 查詢餘額
     * @param $account      //玩家帳號
     * @return array
     */
    public function getBalance($account)
    {
        $res = json_decode(self::send(self::$game_url."/gameboy/player/balance/$account",'','GET'),true);
        if($res['status']['code'] == 0){
            $ret = [
                'code' => '0',
                'msg' => 'getBalance',
                'data' => $res['data']
            ];
        } else {
            $ret = [
                'code' => $res['status']['code'],
                'msg' => $res['status']['message'],
            ];
        }

        return $ret;
    }
    /***
     * 玩家更換密碼
     * URL: /gameboy/player/pwd
     * Method: POST
     * @param $account      //玩家帳號
     * @param $password     //密碼
     * @return array
     */
    public function playerPwd($account,$password)
    {
        $data = array();
        $data['account'] = $account;
        $data['password'] = $password;
        return self::send(self::$game_url.'/gameboy/player/pwd',$data,'POST');
    }
    /***
     * 遊戲廠商列表
     * URL: /gameboy/game/halls
     * Method: GET
     */
    public function gameHalls()
    {
        $res = json_decode(self::send(self::$game_url."/gameboy/game/halls",'','GET'),true);
        return $res;
    }
    /***
     * 遊戲列表
     * URL: /gameboy/game/list/{gamehall}
     * Method: GET
     * @param $gamehall //遊戲廠商id
     * @return array
     */
    public function gameList($gamehall)
    {
        $res = json_decode(self::send(self::$game_url."/gameboy/game/list/$gamehall",'','GET'),true);
        return $res;
    }
    /***
     * 注單查詢
     * 注單查詢以一天基礎
     * URL: /gameboy/order/view
     * Method: GET
     * @param $start_ts        //查詢日期開始時間 ※時區請用UTC-4 格式為RFC3339
     * @param $end_ts          //查詢日期結束時間 ※時區請用UTC-4 格式為RFC3339
     * @param $page             //查詢頁數
     * @param $account          //玩家帳號 P.S.不帶帳號代表查詢全部
     * @param $page_size         //每頁筆數（預設為 500，最大 2000）
     * @return array
     */
    public function getOrderList($start_ts,$end_ts,$page=1,$account='',$page_size=500)
    {

        $start_dt = self::createTime($start_ts);
        $end_dt = self::createTime($end_ts);

        $order_list = [];
        do{
            $data = [
                'starttime' => $start_dt,
                'endtime' => $end_dt,
                'page' => $page,
                'account' => $account,
                'pagesize' => $page_size
            ];
            $res = json_decode(self::send(self::$game_url."/gameboy/order/view",$data,'GET'),true);

            if($res['status']['code'] != 0){
                return [
                    'code' => $res['status']['code'],
                    'msg' => $res['status']['message']
                ];
            }

            $total_page = floor($res['data']['TotalSize']/$page_size);

            foreach ($res['data']['Data'] as $order){
                array_push($order_list,$order);
            }
            $page+=1;

        }while($page <=$total_page);

        $ret = [
            'code' => '0',
            'msg' => 'success',
            'data' => $order_list
        ];

        return $ret;
    }

    /***
     * 單一注單查詢
     * ※PS.gamecode , gamehall 從 遊戲列表 取得
     * URL: /gameboy/order/record
     * Method: GET
     * @param $gamecode     //遊戲代碼
     * @param $gamehall     //遊戲商名稱
     * @param $roundid      //遊戲局號
     * @return array
     */
    public function orderRecord($gamecode,$gamehall,$roundid)
    {
        $data = array();
        $data['gamecode'] = $gamecode;
        $data['gamehall'] = $gamehall;
        $data['roundid'] = $roundid;
        return self::send(self::$game_url."/gameboy/order/record",$data,'GET');
    }

    /***
     * 玩家登出
     * URL: /gameboy/player/logout
     * Method: POST
     * @param $account //player帳號
     * @return array
     */
    public function playerLogout($account)
    {
        $data = array();
        $data['account'] = $account;
        return self::send(self::$game_url.'/gameboy/player/logout',$data,'POST');
    }

    /***
     * curl post 方法
     * @access public
     * @param $url //url地址
     * @param $data //posts数据
     * @param $method
     * @param $isHeader
     * @return mixed //返回curl资源结果
     */
    private static function send($url, $data='',$method, $isHeader=true)
    {
        $header = array();
        $header[] = 'Authorization: '.self::$authorization;
        if ($isHeader) {
            $header[] = 'Content-Type: '.self::$content_Type;
        }
        if (!empty($data)) {
            $url=$url.'?'.http_build_query($data);
//            $url = urldecode($url);
        }
        $ch = curl_init();
        curl_setopt($ch, CURLOPT_URL, $url);
        curl_setopt($ch, CURLOPT_USERAGENT, "Mozilla/5.0 (Windows; U; Windows NT 5.1; en-US; rv:1.8.1.1) Gecko/20061204 Firefox/4");
        curl_setopt($ch, CURLOPT_FOLLOWLOCATION, true);
        curl_setopt($ch, CURLOPT_RETURNTRANSFER, true);
        curl_setopt($ch, CURLOPT_HTTPHEADER, $header);
        if ($method=='POST') {
            curl_setopt($ch, CURLOPT_POST, true);
            curl_setopt($ch, CURLOPT_POSTFIELDS, $data);
        }
        curl_setopt($ch, CURLOPT_SSL_VERIFYPEER, false);
        curl_setopt($ch, CURLOPT_SSL_VERIFYHOST, FALSE);
        $output = curl_exec($ch);
        curl_close($ch);
        return $output;
    }

    /***
     * 生成随机字符串
     * @param int $length
     * @return string
     */
    public function creatStr($length=8)
    {
        $key = '';
        $pattern = '1234567890abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLOMNOPQRSTUVWXYZ';
        for($i=0;$i<$length;$i++)
        {
            $key .= $pattern{mt_rand(0,35)};    //生成php随机数
        }
        return $key;
    }
    /***
     * 生成 Y-m-d\TH:i:sP 格式 时间戳
     * @param $ts //为空则为现在的时间
     * @param $end999 //默认为false若为true则在时间末尾跟上.999
     * @return false|string
     */
    public function createTime($ts='',$end999=false)
    {
        if (!$ts == '') {
            $time = gmdate('Y-m-d\TH:i:s-04:00',$ts -4*3600);
        } else {
            $time = gmdate('Y-m-d\TH:i:s-04:00',time() -4*3600);
        }
        if ($end999==true) {
            $time= gmdate('Y-m-d\TH:i:s.999-04:00',$ts -4*3600);
        }

        return $time;
    }
}