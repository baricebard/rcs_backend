<?php
/**
 * Created by PhpStorm.
 * User: andy
 * Date: 2016/9/13
 * Time: 下午 1:42
 */

namespace app\common\model;

class User extends ModelBase
{
    //protected $table = 'rei_user';

    public function saveScore($amount)
    {
        $this['score'] += $amount;
        $this->save();
    }
}