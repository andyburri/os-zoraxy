<?php

namespace OPNsense\Zoraxy\Api;

use OPNsense\Base\ApiMutableServiceControllerBase;
use OPNsense\Core\Backend;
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

    /**
     * update geoip database
     * @return array
     */
    public function updateGeoipAction()
    {
        $backend = new Backend();
        $response = $backend->configdRun("zoraxy update_geoip");
        return array("response" => $response);
    }

    /**
     * get zoraxy version
     * @return array
     */
    public function versionAction()
    {
        $backend = new Backend();
        $response = $backend->configdRun("zoraxy version");
        return array("response" => trim($response));
    }

    /**
     * update zoraxy binary from GitHub
     * @return array
     */
    public function updateBinaryAction()
    {
        $backend = new Backend();
        $response = $backend->configdRun("zoraxy update_binary");
        return array("response" => $response);
    }
}
