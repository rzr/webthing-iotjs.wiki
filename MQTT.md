# MQTT #


## IOTJS ##

IoT.js is supporting MQTT protocol, so it's straight forward to build a bridge:

Example:

* <https://github.com/rzr/webthing-example/tree/iotjs/mqtt/level/master#>

[![mqtt](
http://image.slidesharecdn.com/mozilla-things-fosdem-2019-190207162845/95/mozillathingsfosdem2019-22-638.jpg?cb=1549557034
)](
https://www.slideshare.net/rzrfreefr/mozillathingsfosdem2019/22
"MQTT")

Resources:

* <https://linuxfr.org/news/nouvelle-carte-oshw-pour-mesurer-la-qualite-de-l-air-interieur#>
* <https://www.slideshare.net/rzrfreefr/mozillathingsfosdem2019/22>
* <https://archive.fosdem.org/2019/schedule/event/project_things/>

### SYSTEMD: ###

Bridge can be installed on [[Gateway]] itself along [[IoTjs]], along MQTT broker:
```sh
ssh pi@gateway.local
sudo apt-get install mosquitto
```

Then service can be started on boot using this scriptlet:

First set some variables we will use in our script:

```sh
unit="rzr-webthing-example-iotjs-mqtt-level"
unit='webthing-example'
dir="${HOME}/usr/local/opt/$unit"
srcdir="${dir}/src/${unit}"
exe="$dir/$unit.sh"
service="$dir/$unit.service"
sudo=sudo
url=https://github.com/rzr/$unit
branch="iotjs/mqtt/level/master"
web_url="https://github.com/rzr/${unit}/tree/${branch}"
mqtt_host=localhost
mqtt_port=1883
httpd_port=8888
property="level"
mqtt_topic="${branch}/${property}" # TODO update with yours
json_url="http://localhost:${httpd_port}/"
property_url="http://localhost:${httpd_port}/properties/${property}"
```

Create luncher script (keep pasting):


```sh
$sudo mkdir -p "$dir"
    cat<<EOF | $sudo tee $exe && $sudo chmod a+rx $exe
#!/bin/sh
set -x
set -e
# TODO: service should wait DCHP answer
ip addr show
ping -c 1 1.1.1.1 || sleep 10 && echo "warning: offline"
curl http://ifconfig.io/all

if [ ! -d ${srcdir} ] ; then
  rm -rf "${srcdir}.tmp"
  mkdir -p "${srcdir}.tmp"
  git clone --depth 1 ${url} -b ${branch} "${srcdir}.tmp"
  mv "${srcdir}.tmp" "${srcdir}"
fi

make \
 -C ${srcdir} \
 start \
 port="${httpd_port}" \
 mqtt_host="${mqtt_host}" \
 mqtt_port="${mqtt_port}" \
 mqtt_topic="${mqtt_topic}" \
 mqtt_topic_key=${mqtt_topic_key} \
 #EOL
EOF
```

Create systemd service:

```sh
cat<<EOF | sudo tee "$service"
[Unit]
Description=$unit $branch $property
Documentation=${url}/tree/$branch
After=network-online.target
Wants=network-online.target
Before=mozilla-iot-gateway.target

[Service]
ExecStart=$exe
User=pi
Restart=always

[Install]
WantedBy=multi-user.target
EOF
```

Install and start it:

```sh
sudo chmod 644 $service
sudo systemctl daemon-reload
sudo systemctl link $service || sudo systemctl enable $service
sudo systemctl enable $unit
sudo systemctl daemon-reload
sudo reboot
```

It should be started on boot.

```sh
$sudo sync \
	&& $sudo systemctl status $unit \
	    || sudo journalctl -u $unit -xe --no-pager
```

Make sure it is working as expected:

```sh
${unit} - $unit
   Loaded: loaded (.../${unit}.service; enabled; vendor preset: enabled)
   Active: inactive (dead)
```

* <https://www.freedesktop.org/wiki/Software/systemd/NetworkTarget/>


## NATIVE: ##

Note that some [[MCU]] platforms ([[TizenRT]], [[Arduino]]) 
are also supporting MQTT API, 
so MQTT can be used in device firmware too.


## MORE: ##

Then it could be a good exercise to port nanomsg to IoT.js, 
and then make an adapter [[Addons]] for moziot [[Gateway]],
the other simpler approach is to use nodejs (I can share ported code ask me)

And then next one can try to do a RUST version:

* <https://github.com/hobinjk/mqtt-adapter/issues/2> (Open)


## LICENSE: ##

* <https://creativecommons.org/licenses/by-sa/4.0/>

* URL: <https://github.com/rzr/webthing-iotjs/wiki/MQTT>

