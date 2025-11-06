<?
namespace app\rcs\controller;

use think\Request;

//處理傳送訊息相關
class MainAcc extends Common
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

    //查詢已發送訊息
    public function getSentList(){
        $ret = $this->logicMainAcc->getSentList($this->param);
        return json($ret);
    }

    //查詢已發送訊息
    public function getMsgInfo(){
        $ret = $this->logicMainAcc->getMsgInfo($this->param);
        return json($ret);
    }

    //
    public function index(){
        return $this->fetch();
    }
}