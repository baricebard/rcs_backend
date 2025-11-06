<?php
/**
 * Created by PhpStorm.
 * User: Administrator
 * Date: 2018/5/8/008
 * Time: 21:54
 */

namespace app\common\service\game;

use app\common\service\BaseInterface;

/**
 * 游戏厂商驱动
 * Interface Driver
 * @package app\common\servicep\game
 */

interface Driver extends BaseInterface
{
    /**
     * 获取驱动参数
     */
    public function getDriverParam();

    /**
     * 获取基本信息
     */
    public function driverInfo();

    /**
     * 配置信息
     */
    public function config();


}