<?
namespace app\rcs\controller;

use think\Request;

class Main extends Base
{
    public function version(){
        dump(THINK_VERSION);
    }

    public function getUserInfo(){

        $ret['user'] = $this->logicMain->getUserInfo();
        if ($ret['user']){
            $ret['code'] = 0;
            $ret['msg'] = 'ok';
        } else {
            $ret['code'] = 112;
            $ret['msg'] = '用戶訊息錯誤';
        }
        return json($ret);
    }

    public function setPwd(){
        $res = $this->logicMain->setPwd($this->param);

        return json($res);
    }

    // rcs 頁面
    public function app(){
        return $this->fetch();
    }

    // 帳務頁面
    public function acc(){
        return $this->fetch();
    }

    // 訊息頁面
    public function msg(){
        return $this->fetch();
    }

    // 主頁面
    public function index(){
        return $this->fetch();
    }
}