<?
namespace app\rcs\controller;

use think\Request;
use app\rcs\logic;

class Api extends Common
{

    public function check_token(){
        $req = Request::instance();

        // if(!$req->isPost()
        //     ){
        //     return json(['code'=>'1','msg'=>'參數不足']);
        // }

        $res = $this->logicApi->check_token($this->param);
        
        return json($res);
    }

    //記錄傳送"完成"的日誌
    public function sendLog(){
        $req = Request::instance();

        // if(!$req->isPost()
        //     ){
        //     return json(['code'=>'1','msg'=>'參數不足']);
        // }

        $res = $this->logicApi->sendLog($this->param);
        
        return json($res);
    }

    //記錄"即將"傳送的訊息(還未傳送)
    public function msgLog(){
        $req = Request::instance();

        // if(!$req->isPost()
        //     ){
        //     return json(['code'=>'1','msg'=>'參數不足']);
        // }

        $res = $this->logicApi->msg_log($this->param);
        
        return json($res);
    }

    //儲存上傳圖片
    public function saveImg(){
        //處理上傳圖片
        $ret = $this->logicApi->saveImg($this->param);
        return json($ret);
    }
   
    //檢查傳送結果
    public function checkres(){
        $req = Request::instance();

        // if(!$req->isPost()
        //     ){
        //     return json(['code'=>'1','msg'=>'參數不足']);
        // }

        $res = $this->logicApi->checkres($this->param);
        
        return json($res);
    }

    public function recieve(Request $request){
        $ret['attend'] = input('attend');
        return json($this->param);
    }

    public function version(){
        return json(THINK_VERSION);
    }
}