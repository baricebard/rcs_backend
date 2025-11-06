<?
namespace app\rcs\controller;

use think\Request;

//處理傳送訊息相關
class MainMsg extends Common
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

    //新增訊息
    public function setMsg(){
        //處理新訊息
        $ret = $this->logicMainMsg->setMsg($this->param);
        return json($ret);
    }
    //新增訊息
    public function getMsgList(){
        //處理新訊息
        $ret = $this->logicMainMsg->getMsgList($this->param);
        return json($ret);
    }

    //無編輯訊息, 只新增不編輯，保留訊息查詢

    //停用訊息
    public function disableMsg(){
        //處理新訊息
        $ret = $this->logicMainMsg->disableMsg($this->param);
        return json($ret);
    }

    //上傳圖片
    public function savePic(){
        //處理上傳圖片
        $ret = $this->logicMainMsg->savePic($this->param);
        return json($ret);
    }

    //
    public function index(){
        return $this->fetch();
    }
}