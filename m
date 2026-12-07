Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAD41606A32F
	for <ath10k@archiver.kernel.org>; Mon,  7 Dec 2026 09:25:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cPQ27AxD;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ORPzmsW+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cL/UbJtD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=q2LLXgfqwD+xrLJorPVwTBLDULLlABEy70l/ShybkrI=; b=cPQ27AxDz51NAc
	nwtL8HkjZv7YdMzp1tbMc0soGNey0JMNitqO6a+GZ9M1/gSMI1dTX3XCkCU+nwWSEaOBro2NsmOSI
	jFtQ3xY71021j8Qg5su26rS4tJu1gKVEs8AwLvW3BGfI588dJCr/t9EcK6SZt4bdzhOZ5dyueUvb4
	lnYwtv5NFmyZE7wbvCux25s/mtGlRIAXEUYPYa20N882jXlqwuoXTrpjYSWNa0Onzxy0OdaWmmhGt
	ocbtr2osbINEtAoroMiOSUvHbI3z0P6Loa0T73LTd0Tdtdj/PCJ3uZFM/fXnuzCQ3jexoSGU/c4SX
	sAWDuOLJuOojfpo4ISFw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaUxu-0000000558m-0mFG;
	Mon, 07 Dec 2026 09:24:58 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaUxr-0000000554e-02Jm
	for ath10k@lists.infradead.org;
	Mon, 07 Dec 2026 09:24:57 +0000
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76jshx2839531
	for <ath10k@lists.infradead.org>; Mon, 7 Dec 2026 09:24:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	q2LLXgfqwD+xrLJorPVwTBLDULLlABEy70l/ShybkrI=; b=ORPzmsW+budKeNmN
	OsnawHo27GXZqN6s69C0+mbmxgxjoaLNh7+8OtN/kHgamoLOYVrbPA+DCitHvkyJ
	bBC0vODP31tI7+iuzRJMxmvy1BGuXWrpPlLG0AUwAVcHN+fm3Y+SwLzGwkxr1bSW
	nuoryOiGO32p/4CjSp43eIX2X7ommX+MrMZHmhhwQwgI+Y+5FYCnrFIc21fhDFKf
	KeibVftDd3e1tSea+XC834ooQzzt0SKKH5Y46wJ3hAReGrPTGTkrbzGlDi13U12E
	TMlcliSzP6Qkz8FRzyZors7xhBI8UiPHbVtXy5Wu3RID90f2XP+t0zlJequM5VRC
	EXV2dA==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbk56nm1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath10k@lists.infradead.org>; Mon, 07 Dec 2026 09:24:49 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7db29d66e9eso8299137.3
        for <ath10k@lists.infradead.org>; Mon, 07 Dec 2026 01:24:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796635488; x=1797240288; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q2LLXgfqwD+xrLJorPVwTBLDULLlABEy70l/ShybkrI=;
        b=cL/UbJtDl/KiG8gu5EYNaAY8zD9SvAktklGiwV5IJyQnzaPVqZuZ/n2+YthpgZBcFl
         UOqhf3i4DA0/Hf0wh4YhBJgKbyDM7h6fpee/zMj8EeLBf+jkEvjYFd2JkpxgPhFaFX6C
         nMS9I4diuRfvAWrWVTSPEOdr7W7i6guwmIfNZfR+dDQjcnxfTBK7FxSSomSyIYm3Sn9D
         4e6SGQwhJg5254MsXxoWY+0fdnpj+1Lyy7HSbsQ0ASi3I0+DcxeGe4WYpYcI7T2ptt0P
         tVXIq3wsPHSPP7liIt8lNdPD6fh2/83/isGE9a+ph5SwkkWmHuCwi4M6IpW4XZOuHXa+
         IhaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796635488; x=1797240288;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q2LLXgfqwD+xrLJorPVwTBLDULLlABEy70l/ShybkrI=;
        b=Ui6Znp18Oyb8JLZbYByEUENc2fVDsa3nKYKoHgiPw2n+BPJey1AzjI741DIYkx87K9
         HbLAIKF969Sb6mV/jgm0xaD41+dzsQGA7LyMpKSiBtMFobApTSKUFRuoBUHXkDsLCLVH
         SphB9XIMxTnMxEnFyx+Istyqjg06TJqzH2dh8Qp5ezy/EDloVnMXkuAA2olbkWcrpRyn
         UgrGUoIJsSnj7JxXL61WDcQfzxUy3mMfLWWt9cuPXMICsPy0EVRIQmXp7nqt9PA7Rw5g
         y+oOzgPyqEZdMLcCeC8q/rEIkdWN8yRwKalN5ngpXM3c+J/otVU4mSgOzYObs+IMmDHn
         Y8Tw==
X-Forwarded-Encrypted: i=1; AL+hErHb8KbjK9hpRNEg9aapASnKYoIsnNJPXJVp2IP6AXeGy4ydHMhHc81c7hcpeWQP41dU6WNn4jk=@lists.infradead.org
X-Gm-Message-State: AB4q+uHEgw5hdkt2FyX1QcN+Yehry6zyHrrCExvu3XZK9kQs9+9iLzxy
	amu0IDOupO92QphmqQLhqi6usd/NnFf5OFogzkTpGFdot0HJi6oIetogWoGxhtTaVaYwfev4HqE
	uGr5y69hXKVWp4xdbcDIqhEfRb6/o+kusWb9y19pR/4N2kX2JgY6L6bukOf7xWYWe
X-Gm-Gg: AZFdTZeu7beE0yujKmJKnWxKDC6JV7zAe3MI9WgsbxDPASUHfyz+x7v6tXgqcS/2/Rv
	vuohBjf6ZH8VRW7/HeMSCV3vrwakJdhFCE5GTT1720uoCm+8XU6SQnVUbIzBmLExEKdgXo9ji6n
	Vk8UoUD7Yj9OevEq9Ne/v0v/J6rVx4vllfUlU0zBdbuj58SuG0MlZ3brzBt3ot9hJ38pF0BHopl
	p3DyRuErXrlhP8PDVE7S98tWqAIY836dhXKAZD7EfC+qYsk4S9/k3oynK0i5IsPMM93noD4es42
	bpiVjufTjepDxd0cqGLGP6ufEr4In4vBvEdGOqTO+ccyCakvqhRySjaIGA0miJTxjfLbw1Q5e28
	8i3cYkkyOL+z7ty+RF9b9iF1atQVyXfk2IyY1quihidppjGDqDtSLopgjwbQH2ihdi46lj03hzg
	AKme+7F8GX0D3tCyPjRKnahThe5gisxTACvLEzQvqdA7WtzqqIPeu6wARYzexjed1A50QcnxSWA
	mQrvVV0d88B/pZ1EE7lrUs4P84S
X-Received: by 2002:a05:6102:6054:b0:7ce:a69d:b020 with SMTP id ada2fe7eead31-7daec56d605mr6995656137.5.1796635488095;
        Mon, 07 Dec 2026 01:24:48 -0800 (PST)
X-Received: by 2002:a05:6102:6054:b0:7ce:a69d:b020 with SMTP id ada2fe7eead31-7daec56d605mr6995610137.5.1796635487552;
        Mon, 07 Dec 2026 01:24:47 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:2022:3328:5af7:2b49])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17435e113sm23233691f8f.52.2026.12.07.01.24.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 01:24:46 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 10:24:40 +0100
Subject: [PATCH v15 1/2] block: partitions: of: Attach partition fwnode to
 the block device
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-block-as-nvmem-v15-1-3beab20f0f95@oss.qualcomm.com>
References: <20261207-block-as-nvmem-v15-0-3beab20f0f95@oss.qualcomm.com>
In-Reply-To: <20261207-block-as-nvmem-v15-0-3beab20f0f95@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyNyBTYWx0ZWRfX+NnDxGvTEdhB
 Y55yOKILA9Cm05vt73xFmDN3tU3QG2XISxztvePEbFEZKvyr8v2Z+d+iudEhaVyLKq9pBMwaKXK
 aVwkaMtJdwswyZDYA/kXuWCzcRr0fb4=
X-Authority-Analysis: v=2.4 cv=S51MU4sP c=1 sm=1 tr=0 ts=6b167b61 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=VwQbUJbxAAAA:8 a=_IYX2gaGVZBpxN60pRUA:9 a=QEXdDO2ut3YA:10
 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-GUID: 4Zn3__sfgSCS14fLUiZF3SmuR-4fk5ZL
X-Proofpoint-ORIG-GUID: 4Zn3__sfgSCS14fLUiZF3SmuR-4fk5ZL
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyNyBTYWx0ZWRfX6JhKc4f+78Mi
 msxFyeq4V6cWuxW6nmVEopsTapPRyiQUFuczgEA2C27oCzFGLkaxPNUnq0fwF8QjSABQ7WyO8/a
 q6TPX1DJ7pCsyb4OQraibzebwPSyluS+y/KUhL+ggud19GFv1KC9mjm8xDnzTHIYuy7c/0CL6MA
 IVoFfRvyEu7QwSmV+chKH54woP77zgEWa45XgnJ1KFQmFXjkeuW4nV7d932NPCNS0iqn8MFwfnY
 vYcU5oTxarpz3GIKXAjcMysKD+YSYp9F4JWRQ6sWhqtkpTJoGdRa3ydxTGQSf8sZAjYoSuDxFO8
 tylRgMAY9ClYh6A/eW8kNu6atNp9ADRZr56pqjUYxIarnib9j/vMCDsUJdaxOuId4lsauV2fJAK
 mLueU9+c3pxaZ74nNiAodiiFLqAYGAGUYlbzqZ+zwIlfTKwYnFEKQMtOmL1FQTAVLwl/+EyxI5b
 ErS2/Ay+9t7l4bNiYJA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 phishscore=0 priorityscore=1501 suspectscore=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070027
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_012455_197853_B5B0A3A5 
X-CRM114-Status: GOOD (  23.52  )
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


