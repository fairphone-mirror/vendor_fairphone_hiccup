/*
 * Copyright (c) 2016-2020 Fairphone B.V.
 *
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *
 *      http://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 */
#pragma once

#include "Hiccupd.hpp"

namespace hiccup {

class BpHiccupd : public BpInterface<IHiccupd> {
  public:
    BpHiccupd(const sp<IBinder>& impl) : BpInterface<IHiccupd>(impl) {}
    Vector<LogFile> *getLastKmsg();
    String16 getBootReason();
    String16 getPowerOnReason();
    String16 getPowerOffReason();
    int32_t  getApiVersion();
};

sp<IHiccupd> getHiccupService();

} /* namespace hiccup */
