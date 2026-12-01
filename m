Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 936E2606A69C
	for <ath10k@archiver.kernel.org>; Tue,  1 Dec 2026 14:05:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kxiOUSpu;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ecXSdaIT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YBgpQncw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=q2LLXgfqwD+xrLJorPVwTBLDULLlABEy70l/ShybkrI=; b=kxiOUSpumi7uo4
	5g6q4dZe3TCqSgOZ3ug6YwnBbXYdfUZ2dBRDsnHpaNnyVZI8mk4buKZ58JwISMvoWgEdHK1wrThzD
	TKaZmC9DOkoxuTlzEzvTOHDyuxooVZvJx+U0k1hPPnJh94ufOfmMewLbeXeIWkAOZiY3HgTWfEjuX
	Lm/LEg5IrPSg/0K3fBIOrHLngDd7xOU0oCFE4C5OufLwkNKpCxMBm6ukG8t23ax0qiMVUAUMFaYSo
	/xS8TJchifBOxdW/+DNzG8w1q89awi2lU59vyNyS/AbgmJmxAO6Zq+R7MEcFLyatmy+bfdjt3ANRf
	YrQweCQalocV026s3/bQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYOUB-00000008LtD-0pEI;
	Tue, 01 Dec 2026 14:05:35 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYOU8-00000008LsJ-2q9l
	for ath10k@lists.infradead.org;
	Tue, 01 Dec 2026 14:05:33 +0000
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1D1bYQ1172519
	for <ath10k@lists.infradead.org>; Tue, 1 Dec 2026 14:05:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	q2LLXgfqwD+xrLJorPVwTBLDULLlABEy70l/ShybkrI=; b=ecXSdaITtII9IvKm
	pD9JJtr13+Oy0FpaOG9CodFHCguIWYhi9rskDdOFTjzVahOm/YKqX64xL6RHythD
	WgRC+hsFns7JMH4XGJAS9GkihnIU38YFCD/7cirI+20kXSYBBa0ZJKpyxjNAmVXc
	KiAeOvM2r/SsUIRensh8I+54hdlmDaXz1YSSDUAjHUQLtgNdafo6ylqoR8uvtq+m
	yahO6qb0tvL+Sac9K/+OqtNn0hcR7wqSpkSNwKmoefHv43N6XGiVnaWwYaaBOI8p
	xpdPdmVqHzNaCMcy1aFQ83VfNDvSXub1GiwyU58HP9pE63sDTlAKjNpViUA0eT7T
	Mv7IEw==
Received: from mail-yx1-f70.google.com (mail-yx1-f70.google.com [74.125.224.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9pts2bva-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath10k@lists.infradead.org>; Tue, 01 Dec 2026 14:05:32 +0000 (GMT)
Received: by mail-yx1-f70.google.com with SMTP id 956f58d0204a3-677c4ca22c5so17879253d50.3
        for <ath10k@lists.infradead.org>; Tue, 01 Dec 2026 06:05:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796133931; x=1796738731; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q2LLXgfqwD+xrLJorPVwTBLDULLlABEy70l/ShybkrI=;
        b=YBgpQncw3rY00Ou9R5YrAcXWX+zJyAiyhyDQbwW855jm+in3i9q387SlFvXdj5M7wb
         Bh6QkRidML4tRH5mhqXSrP52Eb9i3uAluO7rPkQ0kr8KQcswkpNCeceacbpoaKp4YkwG
         AHBXOFABgjyTwBojVlVetYMjAEtsvSlmXaPvIKv1viBX8aQZ6MNpULkdv/lGiapmpPPA
         zOwqV9zE6504zBc+NSHqB1sxFVAOHSQDOzI4emS9lwVe3WV5CcoTzZ5T2jlj317HNAKE
         yg8OtAQyqfXfHTzSZKA5xIhf5Ga5AK6SD7WwzqB4nzcR1WHjlFxj6ErvwvtWKLg4Dn3Z
         3r2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796133931; x=1796738731;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q2LLXgfqwD+xrLJorPVwTBLDULLlABEy70l/ShybkrI=;
        b=E4Mb33h+gOmtPDVOhd0+UJC+6kKu5E3A+l7DD4FDcMVQ/72I/N0JHdWK8moolSl7Ws
         MuKV5PMsfdyIEf7OTRScNRJ3vYkKBTS8AQRxzh/HzmTTbCBj38r8jbRvwrOTHRHwEMw9
         87M9g9Dgp8llVCM9sSk447TGp5n6NdLRaZHifgB25lmVrE1O8jnhVC+A8Rkef7yk9Y7f
         IcVTBd3+ZAymhqhwCmqtFduqSaVvl8JUUGewrNSbMGXkrfMmN635g0nSClwj3wMyx51G
         tDNaWNQvJ00fRncIevBP8UWLIlqY8yl1itoVgTnAh+4qdflP5B8xSPHAme2AmqtkTKE0
         SfxQ==
X-Forwarded-Encrypted: i=1; AL+hErE4KWeBBAk5BQbDo6boHamq+I9UOQCqUECMuZ0QpNSEGkQtS49RKPB55RZ+8/x79wZvGDxLvig=@lists.infradead.org
X-Gm-Message-State: APuU4Z9sME1r6JeAo5Dm3n9Nx5h98kjH+S0DEBTAfmhTULr3wd0vjHkg
	p36eZElJRe3t9mV9wBfqPpUllQaK63b2q9UVrgah0F5MD+8xuJpRPtmIcZUS97aPEHqxDS5et/F
	Xd3Am81qWGsupEC2g5ZBKu6SVKPB4FCv9UHKqSIEajFahWTcctGk6roGyeNwWBMUD
X-Gm-Gg: AZFdTZenBVZa39yt8ICN6aCoNwklQuleDRDtKdJgVIzGm96brT3Zc6Yd9Oaa9WI8qtH
	gFxYtTOWKOjS0ZyOOIdjXxyNg4M9tNaH94NCzb8su07979C35eg9WFeRGBIn6iVsV5KvwLye94s
	cGYPqu4Pu3Wp1Qt2fNXPnbYFAFhZhLOB2kWwDeDnorv+gGMyPJS3+k4Qt3BpQVNMnu0xutZT0M6
	hw69k/6dU8xx0czchpm/e2CQYR67KFu7EXRqKsPHJV6UCtAu0x37NEhrY6GoO92c56xOOfWNDwd
	Wn4ybg4mtZhLQfto7ldUHQPYUBjQ513H3BUsIeDyXUvT0CkA5oWBrI7mReux+loU4S7qRDyyCyO
	eCdeZYoLjTRcwzpJPza+H9GVnIQzbRo8Cpt6qXDkcjFKycFGhwEMrPa5cVrVRdIBYGUmUkZJCdg
	nmDUjIMK4yGYLlosXW4wFPggwkBLJlmsHgYIj5CUSYHQDP2uHNck/5rPTzRRUv/DF6dRfZAaXnS
	15L5cML/i7H9yhz+BQOuPtg8I9C
X-Received: by 2002:a05:690e:140e:b0:67d:a253:ec51 with SMTP id 956f58d0204a3-67df43ce1f4mr15820574d50.31.1796133931003;
        Tue, 01 Dec 2026 06:05:31 -0800 (PST)
X-Received: by 2002:a05:690e:140e:b0:67d:a253:ec51 with SMTP id 956f58d0204a3-67df43ce1f4mr15820439d50.31.1796133929997;
        Tue, 01 Dec 2026 06:05:29 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:2022:3328:5af7:2b49])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bba6a0d65fsm538404065e9.3.2026.12.01.06.05.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 06:05:29 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 15:05:24 +0100
Subject: [PATCH v14 1/2] block: partitions: of: Attach partition fwnode to
 the block device
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-block-as-nvmem-v14-1-3a07f4ff246c@oss.qualcomm.com>
References: <20261201-block-as-nvmem-v14-0-3a07f4ff246c@oss.qualcomm.com>
In-Reply-To: <20261201-block-as-nvmem-v14-0-3a07f4ff246c@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1NSBTYWx0ZWRfXyl+oWL+ZDT+1
 Slt1n10MsPxpPIDjl5/aWeuJBmuU8aWhfLxs4WEpPO5KL4ccq4m47AKr7rFSdDdcWpifxRqFMW4
 UsaA2WDH1VAwdriMiIh8gOrTuoUnb7Jt9GODD+OR9DYkAJoRoYqY/Mmt4l9p+VudU+duT37RYBQ
 wV1CWqltOM8JT9K9f5vRskBPANwJuoGcY4jB4s9phDnLVLXdT5Q2NgarnT9M7zB/3IdthO5BNYz
 b00x/5qd+Mt/j/Mrlp5GVMa8jIRwqI48bNI6ZmqtFabhemYFZ5suZQotF0Pyxa+YCtydPwBzu9a
 +Mk354agcBvnOcU+JgwpBPdqDxCRzeCV2BHvDg9P9DpnqyswGBXyPuE0wFJWtgBql7zYbR286Xf
 jK0liNswPjUMYEuXepm9VG2riyJsSNq89RxCeXq27hjO43wrkt5adeowQ0GWNtgzusHRgGVbABf
 364QMGHFToWjo/qnpnw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1NSBTYWx0ZWRfX194J1hP+JznH
 596u9gxcvDhQX8gy3QInFqvcC7lKsQNThJnfpnK6L1x5aduxN45uSy+VrdfcqbnZuecCY3qbZ/n
 4v5DAxLkNk8oGMeAG8WoHv5x0ltD3mU=
X-Authority-Analysis: v=2.4 cv=Cqoq4X4D c=1 sm=1 tr=0 ts=6b0ed42c cx=c_pps
 a=S/uc88zpIJVNbziUnJ6G4Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=VwQbUJbxAAAA:8 a=_IYX2gaGVZBpxN60pRUA:9 a=QEXdDO2ut3YA:10
 a=nd2WpGr1bMy9NW-iytEl:22
X-Proofpoint-ORIG-GUID: jPZ871s-0ElGK-oQKE5b1l3-OpVB2Odd
X-Proofpoint-GUID: jPZ871s-0ElGK-oQKE5b1l3-OpVB2Odd
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 spamscore=0 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010055
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_060532_751387_8772F3B4 
X-CRM114-Status: GOOD (  23.91  )
X-Spam-Score: -1.5 (-)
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
to the partition's block device with device_set_node(), mirroring the
whole-disk case. This lets consumers describe per-partition properties
in the device tree (for example an NVMEM layout on a partition node) and
look them up through the partition device.

No functional change for existing users, partitions without a matching
device tree node simply get a NULL fwnode.

Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Reviewed-by: Christoph Hellwig <hch@lst.de>
Reviewed-by: Ulf Hansson <ulfh@kernel.org>
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 block/partitions/check.h |  1 +
 block/partitions/core.c  | 20 +++++++++++++++++---
 block/partitions/of.c    |  3 +++
 3 files changed, 21 insertions(+), 3 deletions(-)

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
index b5c59b79ca7cbb28d4d93478ee1c80908f76ee9f..eee954df1ac6ef7dd4f02ad5c9d49aed778bf015 100644
--- a/block/partitions/core.c
+++ b/block/partitions/core.c
@@ -11,6 +11,7 @@
 #include <linux/sysfs.h>
 #include <linux/ctype.h>
 #include <linux/vmalloc.h>
+#include <linux/property.h>
 #include <linux/raid/detect.h>
 #include "check.h"
 
@@ -110,8 +111,17 @@ static struct parsed_partitions *allocate_partitions(struct gendisk *hd)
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
@@ -139,6 +149,7 @@ static struct parsed_partitions *check_partition(struct gendisk *hd)
 
 	i = res = err = 0;
 	while (!res && check_part[i]) {
+		drop_partitions_fwnodes(state);
 		memset(state->parts, 0, state->limit * sizeof(state->parts[0]));
 		res = check_part[i++](state);
 		if (res < 0) {
@@ -247,6 +258,7 @@ static const struct attribute_group *part_attr_groups[] = {
 
 static void part_release(struct device *dev)
 {
+	fwnode_handle_put(dev_fwnode(dev));
 	put_disk(dev_to_bdev(dev)->bd_disk);
 	bdev_drop(dev_to_bdev(dev));
 }
@@ -294,7 +306,8 @@ static const DEVICE_ATTR(whole_disk, 0444, whole_disk_show, NULL);
  */
 static struct block_device *add_partition(struct gendisk *disk, int partno,
 				sector_t start, sector_t len, int flags,
-				struct partition_meta_info *info)
+				struct partition_meta_info *info,
+				struct fwnode_handle *fwnode)
 {
 	dev_t devt = MKDEV(0, 0);
 	struct device *ddev = disk_to_dev(disk);
@@ -343,6 +356,7 @@ static struct block_device *add_partition(struct gendisk *disk, int partno,
 	pdev->class = &block_class;
 	pdev->type = &part_type;
 	pdev->parent = ddev;
+	device_set_node(pdev, fwnode_handle_get(fwnode));
 
 	/* in consecutive minor range? */
 	if (bdev_partno(bdev) < disk->minors) {
@@ -449,7 +463,7 @@ int bdev_add_partition(struct gendisk *disk, int partno, sector_t start,
 	}
 
 	part = add_partition(disk, partno, start, length,
-			ADDPART_FLAG_NONE, NULL);
+			ADDPART_FLAG_NONE, NULL, NULL);
 	ret = PTR_ERR_OR_ZERO(part);
 out:
 	mutex_unlock(&disk->open_mutex);
@@ -564,7 +578,7 @@ static bool blk_add_partition(struct gendisk *disk,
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


