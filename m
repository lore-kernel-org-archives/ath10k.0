Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F5EA606A32F
	for <ath10k@archiver.kernel.org>; Wed,  9 Dec 2026 13:29:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KuXtP+KO;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Hv3E44jC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h+VD3+f2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ZGCrCFsqFt4/+qrbDWunk4J8Up4V5Mi0PBrK0eCXlSA=; b=KuXtP+KOvOE1ng
	64Ca6R4q4do+Sk32AlFlq7i2swaVWDwiCz0eEWnwurwbwNfAXJK56Z78h7+hshgN6YjvH+Bpz+nsg
	GFW7wGyRYibMVj3+U1JX4v+/4HrPJzI2H0tVEcaCIeILW2EbEpV5r3hBzjByItxZDQG9VwmY3dgMC
	0eHRkH+WquBU2G6N8JY+hRog7C50Nc6WMEyUYf+SHkmR069w3fxTsxBoLOUPfHT/csgPSDzITQyri
	uN6mYkKQYN+pwDw+OtXUsgHJIb8191Tk4ZOVLvVOHX6MGxUYNirEV8HTA6jT5qS3THFj2ojhGJZy8
	ypZco6hovdY/Nudbevxw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbHju-0000000C7r0-46w5;
	Wed, 09 Dec 2026 13:29:46 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbHjr-0000000C7qV-3xfw
	for ath10k@lists.infradead.org;
	Wed, 09 Dec 2026 13:29:45 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASBHG2324233
	for <ath10k@lists.infradead.org>; Wed, 9 Dec 2026 13:29:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZGCrCFsqFt4/+qrbDWunk4J8Up4V5Mi0PBrK0eCXlSA=; b=Hv3E44jCS2juD9nu
	SXxZom/pYvSfeZvoGOLq46ZalP4V8m0AVGt5lhZuYAh3hCpw/c90pQVMBAdSgAFi
	dHizomd1/PmzCyhjIw8KMw7F/vQfSW/jx1SD6bIA5kqfGhJG79Hl7nxeccheXIVp
	3RlgIQe/n771u1ZFAgBRmG7y9oaGCeicwEMOcRipRcPk2Zdw6tpnHwdwv9Rsu7XE
	pAxeWEo48kbwG9zBQS+uzWcVowWqggbfAhGYJUXKikRPI8RlYUq+YsjqzkwRht2+
	xHZ8GVkGKzCKqWbjqYyIt+3g/HUGjtD/Mj8g6XymS59xiaVO+Mzwx2HiHgaTArNo
	LygDDQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf2amhfg2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath10k@lists.infradead.org>; Wed, 09 Dec 2026 13:29:43 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93909014c85so222970185a.0
        for <ath10k@lists.infradead.org>; Wed, 09 Dec 2026 05:29:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796822982; x=1797427782; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZGCrCFsqFt4/+qrbDWunk4J8Up4V5Mi0PBrK0eCXlSA=;
        b=h+VD3+f2VJ/jT/QDkUw/W5Cj9LZK2LJ3j7USOvYeWe9eIpWGfflJjpZECbb/rFTdjS
         vJhN4dnMjnGNcSACqf2AmTd/Jk4q7ky4FQdTY++9Zm6EBh8WL4ZbXZNvRN36ENgTfad2
         m/LYNqnXnOgY98vmw2Rk5PlM3Az6Xs1CprWOekSd2R5RnUJrnBhRbYm3Bp+M9FDuf7pd
         Ze18A29RUnIJHWZrTOW08uwKKSfpJ+RfsjZ8cCaA1ORRe27g7wh1OLEUZJlEgGK2PTrK
         zEh66RaRB3h9xfgc276dpOcwd9HKTeX+tGi8oNuGTnONFD92AZqGQ3vdncJdtG4zXwyN
         r4Jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796822982; x=1797427782;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZGCrCFsqFt4/+qrbDWunk4J8Up4V5Mi0PBrK0eCXlSA=;
        b=P4SuAB3BlqiJMv8/DffsVfpIvrhm6b4DR+eWvQ7x2K1Tebj+p8B1EEK9y8bueuw95c
         6pjMDO8PY95R7OI0z981aPgdSQbPrnSjhxzxz0EK3LKKp750d3XBz3ZM9Yd4NC7jUazb
         cnCz83OXQXEJQVW7TEqh/qvFU5NdeTd/7Deynt23bvPWLN0ecOP1+3j8ZqELejzDMLIg
         SK4YwQet5Ug1PIwqOCMHyDe6D9U4nJcUrKkL4qnd2h7eAlLN2KdEKvPa4RswEWGoGzXJ
         JDyQeGnpYVVczuEQ+c9reHq6HR2a0S7I/PwfhZH/uFZngssktn/ZCBiHeiS3QJnZU5al
         bOFA==
X-Forwarded-Encrypted: i=1; AL+hErH+kFDBe6Ua32i86RpuPpu7mxeMBHyNuGlwamH5h3+yFBX84SJnmu+jYHq7XMpysJ5FMOUJfp0=@lists.infradead.org
X-Gm-Message-State: APuU4Z+eTKHTTgumudh+VuDQHbey1c88LFhZXCNe5tO17+hMVDQ8iOP1
	2T1iZSoAqXrKp15X0lROSOnKvaBqI4DAX/9VxE58gRbaSy8QPvNdKkSTFw16mJNMTnM2u4csM11
	iDAM47CFI2M/XeYw9i8mMomilZcfbSQHXzcfcHnA46FuBgnlE8IWDMFIWJix1pX4u
X-Gm-Gg: AZFdTZeq/9niGaHjScjyp+ekR00XFFL+ZT+qiK0qOElKwyzd4g9hffrYdr2d1tEC3Rs
	1jF6hgLIgKV4ijQ8VdtDu6N2kdqFNKtymXLp7jVJ62ODfamZiuzqAy5gz33L5s3Fdlwetr2tka3
	xknkIKz9wLCXnAbLAzsJaxNSHWLZENMYU/iCvhoPet0mwaJ4QgRL1vOAWKZNSLMcb8D6VKcvlFu
	tKwYJvNYYtOqEqQ81Q+moYHtw7wWhdDTIiItby5vJTyxrswDH9xSzx5KrTnNOL3M9VuAiG1mXfC
	64BE9rB5PF7oC9yDrEyCwORyluzDiSvUaG05MOAnQ87g8GEpjaW0JxoxbxVeGtSYlZqZVlLeXWh
	Ur1/iOtVRuzw195N1Ez0XJ+vtfTJJYtKRiSXGvYiJ0SDYO/Xe67zbtqDuAQ4TJI5Yz3iBmgOOUg
	M6lx7A6w7z3EZP0Ff/xPgd4okyHb69qUda7f0Oug6IfajGu3LS33TuJrNfGlf2d/1dlMkoPM5qo
	io7u/VNV0GAMi5KCoZhphwgCnXZ
X-Received: by 2002:ac8:5d8c:0:b0:55c:a5d2:c1d5 with SMTP id d75a77b69052e-55e7da0f0a9mr34853941cf.12.1796822982277;
        Wed, 09 Dec 2026 05:29:42 -0800 (PST)
X-Received: by 2002:ac8:5d8c:0:b0:55c:a5d2:c1d5 with SMTP id d75a77b69052e-55e7da0f0a9mr34852871cf.12.1796822981586;
        Wed, 09 Dec 2026 05:29:41 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:34e1:94a5:f7e3:6faa])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0f23d5b5sm46110225e9.4.2026.12.09.05.29.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 05:29:40 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 14:29:35 +0100
Subject: [PATCH v16 1/2] block: partitions: of: Attach partition fwnode to
 the block device
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-block-as-nvmem-v16-1-da95d4f75e18@oss.qualcomm.com>
References: <20261209-block-as-nvmem-v16-0-da95d4f75e18@oss.qualcomm.com>
In-Reply-To: <20261209-block-as-nvmem-v16-0-da95d4f75e18@oss.qualcomm.com>
To: Ulf Hansson <ulfh@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Jens Axboe <axboe@kernel.dk>,
        Johannes Berg <johannes@sipsolutions.net>,
        Jeff Johnson <jjohnson@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Marcel Holtmann <marcel@holtmann.org>,
        Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
        Balakrishna Godavarthi <quic_bgodavar@quicinc.com>,
        Rocky Liao <quic_rjliao@quicinc.com>,
        "David S. Miller" <davem@davemloft.net>,
        Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
        Simon Horman <horms@kernel.org>,
        Srinivas Kandagatla <srini@kernel.org>, Andrew Lunn <andrew@lunn.ch>,
        Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>,
        Saravana Kannan <saravanak@kernel.org>,
        Christian Marangi <ansuelsmth@gmail.com>,
        Eric Dumazet <edumazet@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Eric Dumazet <edumazet@kernel.org>
Cc: linux-mmc@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-block@vger.kernel.org, linux-wireless@vger.kernel.org,
        ath10k@lists.infradead.org, linux-bluetooth@vger.kernel.org,
        netdev@vger.kernel.org, daniel@makrotopia.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Christoph Hellwig <hch@lst.de>
X-Mailer: b4 0.14.2
X-Proofpoint-ORIG-GUID: rztfLd6W0JYwxMXN1axKbTbMluMXoRfv
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1MCBTYWx0ZWRfX4JyZfc/xwiCv
 YdDCCSQrIEstxxXdcIUQiFNv8EZEQxRxgvCqdKpMOjYSZUtrPO6Mnfw61lhKZySSSP9cRonZouV
 M6vEFRpONhnFzkiRRzAe3hE8WNAUOugq06CXZnBhcf0igVZ3rGnP2WAL/RoiMVQ0FWdvrtg6gcV
 qFrwaRupK6e3aeGaGTbwvKTA6VTUHr4U6nGNdI/GXngYQSrgTEi0ylBzQLd5DEIDA2hjgsV18Bt
 xGUQ4xE3PO/B4lz0eeMPWJfurdADzRpfzMQ7k6TU3HJ9A8tRiZaxp5VUSid1ZaDxzW6Oe0GfeZ0
 UU5oNMfPUioMkI4FnEeFy7jGuqT0B0lQtoRY0d3lAuqIVFJll4h4B4PERjNT8Kl/s9gO5koVzdz
 g9tF8bDQ2mR8WVs1ZOT/M8QSUITYRb7iw3yx5vPnrl1SDO0Z9zkt9N60GF7u0pQ7fAoJZjbg+JF
 MJHz0qrEkAiawSPG0BQ==
X-Authority-Analysis: v=2.4 cv=QYTzLcbv c=1 sm=1 tr=0 ts=6b1957c7 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=1F9jiJWphyhxmvBvXugA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-GUID: rztfLd6W0JYwxMXN1axKbTbMluMXoRfv
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1MCBTYWx0ZWRfX0QnMLFPplree
 yvCuozpWQH/AyVfY8iSufwHQmPuj+lGXA0fa2uw4VtddIEf00wlqq5PaHsQnzVV+TIFusd+UR8g
 dvUZslJamnVpL6NBwezrWDVqiH38KsQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 impostorscore=0 spamscore=0 clxscore=1015
 priorityscore=1501 bulkscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090050
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_052944_178790_6ADA41AF 
X-CRM114-Status: GOOD (  25.80  )
X-Spam-Score: -2.8 (--)
X-BeenThere: ath10k@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <ath10k.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/ath10k/>
List-Post: <mailto:ath10k@lists.infradead.org>
List-Help: <mailto:ath10k-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/ath10k>,
 <mailto:ath10k-request@lists.infradead.org?subject=subscribe>
Sender: "ath10k" <ath10k-bounces@lists.infradead.org>
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The OF partition parser reads offset, size and label from each
"fixed-partitions" child node but does not associate that node with the
resulting partition block device. As a result a partition has no
of_node, unlike the whole-disk device which gets its firmware node via
add_disk_fwnode().

Carry the partition's device tree node through the parser and attach it
to the partition's block device, mirroring the whole-disk case. Only the
device tree node is attached, not the firmware node: no driver ever binds
to a partition, so it must not claim the node, which a device that does
bind one may need, such as an NVMEM layout described by that node.

This lets consumers describe per-partition properties in the device tree
(for example an NVMEM layout on a partition node) and look them up
through the partition device.

No functional change for existing users, partitions without a matching
device tree node simply get a NULL of_node.

Reviewed-by: Ulf Hansson <ulfh@kernel.org>
Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Reviewed-by: Christoph Hellwig <hch@lst.de>
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 block/partitions/check.h |  1 +
 block/partitions/core.c  | 22 +++++++++++++++++++---
 block/partitions/of.c    |  3 +++
 3 files changed, 23 insertions(+), 3 deletions(-)

diff --git a/block/partitions/check.h b/block/partitions/check.h
index b0997467b61a54a8a621b9c155c8329289649460..326081499d9a6be730dbd659c110449cfa06921f 100644
--- a/block/partitions/check.h
+++ b/block/partitions/check.h
@@ -17,6 +17,7 @@ struct parsed_partitions {
 		int flags;
 		bool has_info;
 		struct partition_meta_info info;
+		struct fwnode_handle *fwnode;
 	} *parts;
 	int next;
 	int limit;
diff --git a/block/partitions/core.c b/block/partitions/core.c
index b5c59b79ca7cbb28d4d93478ee1c80908f76ee9f..d609c424331b7857ca222fb06e68fc1a71bf47cf 100644
--- a/block/partitions/core.c
+++ b/block/partitions/core.c
@@ -11,6 +11,8 @@
 #include <linux/sysfs.h>
 #include <linux/ctype.h>
 #include <linux/vmalloc.h>
+#include <linux/of.h>
+#include <linux/property.h>
 #include <linux/raid/detect.h>
 #include "check.h"
 
@@ -110,8 +112,17 @@ static struct parsed_partitions *allocate_partitions(struct gendisk *hd)
 	return state;
 }
 
+static void drop_partitions_fwnodes(struct parsed_partitions *state)
+{
+	for (int i = 0; i < state->limit; i++) {
+		fwnode_handle_put(state->parts[i].fwnode);
+		state->parts[i].fwnode = NULL;
+	}
+}
+
 static void free_partitions(struct parsed_partitions *state)
 {
+	drop_partitions_fwnodes(state);
 	vfree(state->parts);
 	kfree(state);
 }
@@ -139,6 +150,7 @@ static struct parsed_partitions *check_partition(struct gendisk *hd)
 
 	i = res = err = 0;
 	while (!res && check_part[i]) {
+		drop_partitions_fwnodes(state);
 		memset(state->parts, 0, state->limit * sizeof(state->parts[0]));
 		res = check_part[i++](state);
 		if (res < 0) {
@@ -247,6 +259,7 @@ static const struct attribute_group *part_attr_groups[] = {
 
 static void part_release(struct device *dev)
 {
+	of_node_put(dev->of_node);
 	put_disk(dev_to_bdev(dev)->bd_disk);
 	bdev_drop(dev_to_bdev(dev));
 }
@@ -294,7 +307,8 @@ static const DEVICE_ATTR(whole_disk, 0444, whole_disk_show, NULL);
  */
 static struct block_device *add_partition(struct gendisk *disk, int partno,
 				sector_t start, sector_t len, int flags,
-				struct partition_meta_info *info)
+				struct partition_meta_info *info,
+				struct fwnode_handle *fwnode)
 {
 	dev_t devt = MKDEV(0, 0);
 	struct device *ddev = disk_to_dev(disk);
@@ -343,6 +357,8 @@ static struct block_device *add_partition(struct gendisk *disk, int partno,
 	pdev->class = &block_class;
 	pdev->type = &part_type;
 	pdev->parent = ddev;
+	/* attach the device tree node only, leave the firmware node unclaimed */
+	pdev->of_node = of_node_get(to_of_node(fwnode));
 
 	/* in consecutive minor range? */
 	if (bdev_partno(bdev) < disk->minors) {
@@ -449,7 +465,7 @@ int bdev_add_partition(struct gendisk *disk, int partno, sector_t start,
 	}
 
 	part = add_partition(disk, partno, start, length,
-			ADDPART_FLAG_NONE, NULL);
+			ADDPART_FLAG_NONE, NULL, NULL);
 	ret = PTR_ERR_OR_ZERO(part);
 out:
 	mutex_unlock(&disk->open_mutex);
@@ -564,7 +580,7 @@ static bool blk_add_partition(struct gendisk *disk,
 	}
 
 	part = add_partition(disk, p, from, size, state->parts[p].flags,
-			     &state->parts[p].info);
+			     &state->parts[p].info, state->parts[p].fwnode);
 	if (IS_ERR(part)) {
 		if (PTR_ERR(part) != -ENXIO) {
 			printk(KERN_ERR " %s: p%d could not be added: %pe\n",
diff --git a/block/partitions/of.c b/block/partitions/of.c
index 53664ea06b6540e3d1155141adaafac7286f2d21..4fc7c80c407de42b2b31be2c82e0e6bc2a30c9e3 100644
--- a/block/partitions/of.c
+++ b/block/partitions/of.c
@@ -3,6 +3,7 @@
 #include <linux/blkdev.h>
 #include <linux/major.h>
 #include <linux/of.h>
+#include <linux/property.h>
 #include <linux/string.h>
 #include "check.h"
 
@@ -62,6 +63,8 @@ static void add_of_partition(struct parsed_partitions *state, int slot,
 		partname = of_get_property(np, "name", &len);
 	strscpy(info->volname, partname, sizeof(info->volname));
 
+	state->parts[slot].fwnode = fwnode_handle_get(of_fwnode_handle(np));
+
 	seq_buf_printf(&state->pp_buf, "(%s)", info->volname);
 }
 

-- 
2.34.1


