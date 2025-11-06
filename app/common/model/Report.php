<?php
/**
 * Created by PhpStorm.
 * User: Administrator
 * Date: 2018/6/22/022
 * Time: 2:18
 */

namespace app\common\model;


class Report extends ModelBase
{


    public function saveReport($report){

        $old_report = $this->getReport($report['date_ts'],$report['date_ts']+86399,$report['report_sn']);



    }



}