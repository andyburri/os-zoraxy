<?php

namespace OPNsense\Zoraxy\Api;

use OPNsense\Base\ApiMutableServiceControllerBase;
use OPNsense\Zoraxy\General;

/**
 * Class ServiceController
 * @package OPNsense\Zoraxy
 */
class ServiceController extends ApiMutableServiceControllerBase
{
    protected static $internalServiceClass = '\OPNsense\Zoraxy\General';
    protected static $internalServiceTemplate = 'OPNsense/Zoraxy';
    protected static $internalServiceEnabled = 'enabled';
    protected static $internalServiceName = 'zoraxy';
}
