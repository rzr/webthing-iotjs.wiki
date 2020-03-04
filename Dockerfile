#!/bin/echo docker build . -f
# -*- coding: utf-8 -*-
# SPDX-License-Identifier: MPL-2.0
#{
# Copyright: 2019-present Samsung Electronics France SAS, and other contributors
#
# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/ .
#}

FROM ruby
RUN apt-get -y update && apt-get -y install libicu-dev cmake && rm -rf /var/lib/apt/lists/*
RUN gem install github-linguist
RUN gem install gollum
RUN gem install org-ruby  # optional

LABEL maintainer="Philippe Coval (rzr@users.sf.net)"
ENV project webthing-iotjs-wiki
ENV workdir /usr/local/opt/${project}/src/${project}
COPY . ${workdir}/
WORKDIR ${workdir}

EXPOSE 8888
ENTRYPOINT [ "/usr/bin/make" ]
CMD [ "start" ]
