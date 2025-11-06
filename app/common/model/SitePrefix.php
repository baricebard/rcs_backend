<?php
/**
 * Created by PhpStorm.
 * User: Administrator
 * Date: 2018/5/15/015
 * Time: 1:33
 */

namespace app\common\model;


class SitePrefix extends ModelBase
{
    public function getPrefix($site_id,$code){

        $prefix = $this->getValue(['site_id'=>$site_id,'code'=>$code],'prefix');

        return $prefix;
    }
}