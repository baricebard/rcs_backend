<?php
/**
 * Created by PhpStorm.
 * User: Administrator
 * Date: 2018/8/4/004
 * Time: 22:39
 */

namespace app\test\logic;

use think\Session;

class Index extends Common
{
    public function getReport(){

        $ts= time();
        $ts = strtotime(date('Y-m-d',$ts));
        $user = Session::get('user');
        $reportM = $this->modelReport;

        //$reportM->where('user_id','=',$user['id']);
        //$reportM->where('date','=',$ts);

        $report = $reportM->getInfo([['user_id','=',$user['id']],['date','=',$ts]]);

        dump($reportM->getLastSql());
        dump($report);


    }


    public function getChatMsg(){

        $where = [];
        $field = true;
        $order = '';
        $paginate = 8;

        return $this->modelRoomChat->getList($where,$field,$order,$paginate);
    }

}