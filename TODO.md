# TODO #

Work in progress to be documented in separate pages.

* [[MQTT]]
* [[Armbian]]

## XR ##

Check [[XR]] page


## PYTHON ##

Compare performance to python and uPy

* <https://github.com/mozilla-iot/webthing-python>
* <https://pypi.org/project/webthing/>
* <https://github.com/mozilla-iot/webthing-upy>


## DOCKER COMPOSE ##

Or if using docker-compose:

```
docker-compose --verbose run start/board/artik530

Recreating webthingnode_web_1
Attaching to webthingnode_web_1
web_1  | log: Loading platform: artik710
web_1  | Usage:
web_1  | /usr/bin/iotjs example/platform/index.js [port]
web_1  | Try:
web_1  | curl -H "Accept: application/json" http://localhost:8888
web_1  |
web_1  | log: SW404 ready:null
web_1  | log: SW403 ready:null
web_1  | log: gpio: RedLed: ready? (null expected): null
web_1  | log: gpio: BlueLed: ready? (null expected): null
web_1  | log: gpio: SW404: update: true
(...)
web_1  | log: gpio: BlueLed: writing: true
(...)
(... user hit Ctrl+C ...)
Gracefully stopping... (press Ctrl+C again to force)
Stopping webthingnode_web_1 ...
Stopping webthingnode_web_1 ... done
```

## WINDOWS ##

* Use docker on windows or try WSL:
  * <https://docs.microsoft.com/en-us/windows/wsl/install-win10> 
  * <https://www.npmjs.com/package/shx>


## ADAPTER ##

* <https://github.com/xoseperez/espurna/issues/1506> (Open)
* <https://github.com/xoseperez/espurna/wiki/RESTAPI>


## SENSOR: ##

* <https://www.amazon.com/WINGONEER-Voltage-Detector-Terminal-Arduino/dp/B06XHKZCD4/ref=rzr-21#>
* <http://qqtrading.com.my/voltage-sensor-module#>
* <http://www.instructables.com/id/Arduino-Voltage-Sensor-0-25V/#>


## PWM: ##

* <https://www.npmjs.com/package/pwm#>
* <https://github.com/djdeath/pwm#>
* <https://www.npmjs.com/package/raspi-pwm#>
* <https://www.npmjs.com/package/raspi-soft-pwm#>
* <https://www.npmjs.com/package/rpio-pwm#>


## OPENDATA: ##

* <https://www.thingful.net/?lat=48.1326&lng=-1.6554&z=20>
* <https://maps.luftdaten.info/#14/48.1326/-1.6554#>
* <https://maps.luftdaten.info/grafana/d-solo/000000004/single-sensor-view?orgId=1&panelId=2&var-node=27752#>


## COMMUNITY: ##

[![
stats
](
https://pbs.twimg.com/media/EAtpMUwWsAEdxK6?format=jpg&name=small
)](
https://social.samsunginter.net/@rzr/102529476332523798# 
"stats"
)


## MISC ##

* <https://gitlab.com/webthings/all-webthings/tree/master/webthings/system-resources#>

