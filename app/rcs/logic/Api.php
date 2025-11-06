<?
namespace app\rcs\logic;

use think\Session;

class Api extends Common
{

    public function check_token($param) {
        //dump($param);
        $ret = [
            'token'=>'0',
            'score'=>'500'
        ];
        return ['code'=>'0','msg'=>'憑證正確','data'=>$ret];
    }

    public function sendLog($param) {
        //dump($param);
        return ['code'=>'0','msg'=>'記錄完成','data'=>$param];
    }
    //上傳圖片
    public function uploadImg(){
        //處理上傳圖片
        $ret = $this->logicApi->uploadImg($this->param);
        return json($ret);
    }

    public function checkres($param) {
        //dump($param);
        return ['code'=>'0','msg'=>'記錄完成','data'=>$param];
    }

}