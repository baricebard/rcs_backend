<?
namespace app\rcs\logic;

use think\Session;

//訊息相關的 API
class MainMsg extends Common
{
    // public function _initialize(){
    //     parent::_initialize();
    // }

    public function getUserInfo(){
        $user = Session::get('user');
        if($user){
            return $user;
        }else{
            return false;
        }
    }

    //新增訊息
    public function setMsg($param){
        
        if (!$param['msg']) {
            return ['code'=>'1','msg'=>'缺少訊息 id, msg'];
        }

        //$img = request()->file('file');
        //$info = $img->move(ROOT_PATH . 'public' . DS . 'upload');

        $user = session::get('user');
        if ($param['id']) {
            //編輯訊息
            $msg = $this->modelRcsMsg->getInfo(['id'=>$param['id']]);
            if (!$msg) {
                return ['code'=>'2','msg'=>'訊息不存在'];
            }

            if($msg['status'] != 1){
                return ['code'=>'3','msg'=>'本訊息無法更改'];
            }

            $msg['msg'] = $param['msg'];
            $msg['cs_tel'] = $param['cs_tel'] ? $param['cs_tel'] : '';

            $this->modelRcsMsg->setInfo($msg);

            return ['code'=>'0','msg'=>'編輯訊息成功', 'data'=>$msg];
        } else {
            $newMsg = [
                'user_id' => $user['id'], // 使用者 ID
                'msg' => $param['msg'],
                //'img' => DS.'upload'. DS. $info->getSaveName(), // 圖片路徑
                'cs_tel' => $param['cs_tel'] ? $param['cs_tel'] : '',
                'status' => 1, // 狀態 1:啟用中, 0:停用
            ];
            $newMsg['id'] = $this->modelRcsMsg->addInfo($newMsg);
            return ['code'=>'0','msg'=>'新增訊息成功', 'data'=>$newMsg];
        }
    }

    //停用訊息
    public function disableMsg($param){
        //停用訊息
        
        //有傳送過的 "保留" (備查)

        //沒有傳送過的刪除 (沒有用就刪了)
    }

    //取得訊息列表
    public function getMsgList($param){
        //
        $where = [];
        $field = true;
        $order = '';
        $paginate = false;

        $list = $this->modelRcsMsg->getList($where,$field,$order,$paginate);
        return ['code'=>'0','msg'=>'ok', 'data'=>$list];
    }

    //上傳圖片
    public function savePic($param){

        if (!key_exists('msg_id',$param)) {
            return ['code'=>'101','msg'=>'缺少訊息 id'];
        }

        $msg = $this->modelRcsMsg->getInfo(['id'=>$param['msg_id']]);
        //dump($msg);
        if (!$msg) {
            return ['code'=>'102','msg'=>'訊息不存在'];
        }

        $img = request()->file('file');
        //list($type, $img) = explode(';', $param['pic']);

        if (!$img) {
            return ['code'=>'103','msg'=>'缺少圖片'];
        }

        if($msg['status'] != 1){
            return ['code'=>'104','msg'=>'本訊息無法更改圖片'];
        }

        $info = $img->move(ROOT_PATH . 'public' . DS . 'upload');

        $msg['img'] = DS.'upload'. DS. $info->getSaveName();
        //dump($msg);

        $this->modelRcsMsg->setInfo($msg);
        
        //dump($info);
        // echo $img->getError();
        // echo $info->getExtension();
        // 输出 20160820/42a79759f284b767dfcb2a0197904287.jpg
        // echo $info->getSaveName();
        // 输出 42a79759f284b767dfcb2a0197904287.jpg
        // echo $info->getFilename(); 

        //這個可以直接鏈接網址訪問
        //dump(DS.'upload'. DS. $info->getSaveName());

        return ['code'=>'0','msg'=>'上傳圖片成功', 'data'=>$msg];
    }
}