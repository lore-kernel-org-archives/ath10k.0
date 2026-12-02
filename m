Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C171606A6AC
	for <ath10k@archiver.kernel.org>; Wed,  2 Dec 2026 06:09:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GCqYsi9G;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XIccORUb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hxa2DYAa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=8o2f2LO+Q08jEkK4I/fmR7JS28lSGNqyEJRrkNOJaFM=; b=GCqYsi9Gpfp1rc
	3TtaV8DmxO0NO6IqhppU2AX00T5OLY0b0qs9BKemYK1/adMmwwEr7N+JsEJT5AlFPxRisC/7MlJzW
	GtN7k6kqdPiSBIzclGod2xkty6xheWf6qgnNuwVPkF1eYKuFz0PApldu+OcliETqrXgD3cHRsfz4s
	ZseZQVWUezSK+Cmm0WTvw+HPr4l6aJgpnNv6VTYSqccv/Xfq3W65NE4YJYPBSMNdQbH6ByvZwhwmJ
	Wq2vL1PDwlgGcGovGVSgHA/VER2ZGhbqZJByYnqeUHIValTKBMEZGQxR/sxD8VppPqsfJH4tAayS2
	CHVKuoLBJuUU+f00Yd7w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYdX4-0000000ALp3-49VL;
	Wed, 02 Dec 2026 06:09:34 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYdX2-0000000ALjL-1xnn
	for ath10k@lists.infradead.org;
	Wed, 02 Dec 2026 06:09:33 +0000
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B22uLJD3302500
	for <ath10k@lists.infradead.org>; Wed, 2 Dec 2026 06:09:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8o2f2LO+Q08jEkK4I/fmR7JS28lSGNqyEJRrkNOJaFM=; b=XIccORUbEOgisAaP
	0WK3qYwIlHBL9chLjjOvXTb1lzHlamcrHG0zFOtwZRkTpqbAMQPlyc33zJtIl20T
	wZ5Tfk5cOcyaWgEapQ5OUlk7Tv4BACFBYEW4SbmJbBK63fOl7vf0/dYle4dZ4pGJ
	+P2QlQs04Oap9SObxDCPY8ccYIR7FQVKXadgqJIYlHkcarwJNAyQVK2NGrG58xO9
	jnHhZfb1MrT5t8fWBxbMEuGTqqJOa9TQEn/HtUZOvMTyLIG4MKR/17Q3Iezo9Ql2
	rhuI7vQ1F/V80qd+R2ChwjI9uSU9d+RZ502GTE/iQCCzU+a/vfn7gDfJ9mR63OpQ
	oisR/A==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4m9hyt5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath10k@lists.infradead.org>; Wed, 02 Dec 2026 06:09:31 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-386b8624cf7so659452eec.1
        for <ath10k@lists.infradead.org>; Tue, 01 Dec 2026 22:09:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796191770; x=1796796570; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8o2f2LO+Q08jEkK4I/fmR7JS28lSGNqyEJRrkNOJaFM=;
        b=hxa2DYAaEhQ9rcqtZYzjEpLK70ylyqqwiZ+iL/Qy/naNvpqSUq/16emsSXUaRguv2T
         1s3JITScpwxcmHodspGjS4Uq62i1z+TZllFVhp/ncBZG2/FJzqUQ1AYPFWAXkodVTzHI
         rJnysKQNOl8fhxpiH56PYAIcKUmxS+sucvl7U0XEgCHWhRowXtdh6pzahyWQpKjiQuQc
         4H0o3pMjOOjGdgHgfK5Ebi6u7Z4Et8qFAzS827bkXM/7h4c6gyw318eEx8QejPjGwHsG
         nrcIkQce+LlFeE8eK6MYeVlSSGoU9K+HwhOIVUCk3t7Eq/f58/mXvjCkUSx53m/9Vin5
         QQeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796191770; x=1796796570;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8o2f2LO+Q08jEkK4I/fmR7JS28lSGNqyEJRrkNOJaFM=;
        b=0DlJ+yA8NAd1+pQTWl3SPmoz3aOhEB3EzemxMSTrAwj0FoZlPi+DiwB+3Jip0Xdzeg
         HjW/S3YN8YBzh+rTCPHa/KW28YREcxrsu1N6OJ7BMC7IOSszrJim0PjHYOocafvxZy9y
         SOMrhZdxPeumv1eIMUFYcmu3L303gdF9HKFbPD+jXqaqWYQXciCuTtvOT+TwrPW017r1
         K8rirNCK0hpd9//2eiFRPdp+8PTWvFRdo8fzzMbscCmRSxtjZ+JVv7MxSgnP+MQUqCNc
         /eu2hLmV0KieK7ZewPPXXyDxvYALyKMEtS9NW9Epe2lDKm76TPpN1FOlDJifQyLJgJrM
         Ou6Q==
X-Forwarded-Encrypted: i=1; AL+hErGISvOOue161qoP/tELwBHT2Z24VL1zpsfkzRFoDTPUvYtz2mTkKAD3oBauk7lvxeLdukvvDNY=@lists.infradead.org
X-Gm-Message-State: APuU4Z9TemawAHhGdHuK9iy8r7L8c9tcJRHzEleBvPzOXZVqZnDLC/vd
	9eE0YeQuMkH+ORjD8+ghK5xOUwpXgSZW6m3BHMSxfj7YSUVXH9BhuT+wKrJs0uGuqH7XEe9/vMk
	bai8D19r6uL8WqBgPr7L+Cg2HpJS4ZXBSXkdzBM5pVBt/niGNEUl4w1W9BAY4kAlKfSpEGA6H1k
	0=
X-Gm-Gg: AZFdTZfeDzsaL9WEZtMFb5pHRzcvSjfMxD+o/Do+cVXsDBMAT+fLUkgGLViD+dHbt+E
	5Q4Zz6QSFv0F4a53xwz5LDILmvyFi9+FtqzYBunfdXQWTufoUZrzmDo2nmeckJqngDn6iaofkq/
	45pQ+7wWOBtjHxIxScggWGlALLjhx/bV8Z4GP7z9BUgEotKJQtb/4bL3GCumPqBsa4skd0kipoh
	88Kt3KpMccHxEGF4SrWdQtqupwwG8tQBs1hOQnqt8iiIZ+TKndoEW9e7hTZ4aVz7lsjVgyyFmhr
	qWhQNTyaI6F4Kv6nkH/e9RUiDArqAtlI9R6hWvvff3D9kmzAfB+RwDWjAuLxjcImm9yrN+GRDlF
	Mo3s2iJbpsu4yFjjlbYl7weZ4fehnvkrucjM7i8Qf5D1eXTpO9oTm28CNkVhs9mayb9rIRJDU5W
	ZbAMIqnwK0dimPR3URHkxOGY45
X-Received: by 2002:a05:7300:c01a:10b0:387:3032:8cfe with SMTP id 5a478bee46e88-387303296c5mr1738972eec.25.1796191770195;
        Tue, 01 Dec 2026 22:09:30 -0800 (PST)
X-Received: by 2002:a05:7300:c01a:10b0:387:3032:8cfe with SMTP id 5a478bee46e88-387303296c5mr1738946eec.25.1796191769640;
        Tue, 01 Dec 2026 22:09:29 -0800 (PST)
Received: from hu-kangyang-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm145065345eec.11.2026.12.01.22.09.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 22:09:28 -0800 (PST)
From: Kang Yang <kang.yang@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 22:09:14 -0800
Subject: [PATCH ath-next v5 05/12] wifi: ath10k: also wake remaining
 blocked waiters
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-recovery-v4-v5-5-f980968eec16@oss.qualcomm.com>
References: <20261201-recovery-v4-v5-0-f980968eec16@oss.qualcomm.com>
In-Reply-To: <20261201-recovery-v4-v5-0-f980968eec16@oss.qualcomm.com>
To: Jeff Johnson <jjohnson@kernel.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Cc: Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
        linux-wireless@vger.kernel.org, ath10k@lists.infradead.org,
        linux-kernel@vger.kernel.org, Kang Yang <kang.yang@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796191762; l=3900;
 i=kang.yang@oss.qualcomm.com; s=20260921; h=from:subject:message-id;
 bh=zcY7Z+UmXlidNbnpORgEts8p+rHqYVuMUK/Zd2gZ89s=;
 b=uzAoY3j/Sa+yZPWll/e+dp6s31CNoDVJ+4OtIcpjg/gVQJxGbPoH4U6zYlF/3QgnEHTMDiHwG
 F8JGCDCdjRHC5LrPngHSFuWUjqTDvSM3ysI+Vd2UV38yr5ch5y37xcy
X-Developer-Key: i=kang.yang@oss.qualcomm.com; a=ed25519;
 pk=qz684ZqyU2kfjPKl3UVYeUcHg1oCLfFIhi0n3vK+MFk=
X-Proofpoint-GUID: NVYvAFhJwNeQUYGwmJl1Rt8ss5EdQdSj
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAyNCBTYWx0ZWRfX+yk4lYeLGt7X
 5xtjQqytqdbQCt3WKQpSYxRV1ycRk6Ls/BROoNreo2Hx2cxKdCidY4EkFEKxHjTNv2ZYcvqtG69
 /rhLM1AhOFhIFfbk7uJGKUSHLQsJxrQ=
X-Authority-Analysis: v=2.4 cv=Y+1tIReN c=1 sm=1 tr=0 ts=6b0fb61b cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=IOUMnZVgalWeg46eWFIA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-ORIG-GUID: NVYvAFhJwNeQUYGwmJl1Rt8ss5EdQdSj
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAyNCBTYWx0ZWRfXxguDnEeYV3wm
 NK8E0DCa4LUtCbgKEQkBBCbvxmpaPR6+Kr6rRjNEnW7ZKYTYGXUpYVOEdXkEOInxuYozmORjJpw
 xb5LFs/YdRe8koUM7ZBedPPPVyJ2PWs5ZADD+26XczoBgh05IVnAXofsWrXVepyLsstcL7WdLPd
 uV/FteqL6q5Mw5Eo3o3hXqKVBpOwh2+f37Xvx7hvhUqVJu11a4ziqpkPrrkTCXFsABy2HFAAZ8b
 Y0oVgHZLEXzIh0REgjL8AylBVvXfESAKbh0Q275XSRwTf9CBjMuKdvldWi3GiMdtumFUWDNAd75
 9sgi8hYO+1ynkZsHzTXHMry/sGYZYBgPCofv2LPlWlqPU42gKRQkhd9u5o0MuUL/QW7RFscmy1/
 ks9ERUgxgkykBUL/DRWdpyD17KgUTpDFHAC288NA8C5dxDKu9c8oajmDOab3/woFJr15motGajh
 Y9/W50MICbd3iZxLZsg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_01,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 spamscore=0 adultscore=0 lowpriorityscore=0 impostorscore=0
 malwarescore=0 priorityscore=1501 suspectscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020024
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_220932_637179_17D2A2A0 
X-CRM114-Status: GOOD (  13.04  )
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ath10k_core_wake_all_waiters() still misses several completions,
leaving their callers blocked after the driver has given up on the
device.

In particular, callers waiting on peer_delete_done, target_suspend,
wow.wakeup_completed, peer_stats_info_complete or wmi.radar_confirm
continue sleeping until their individual timeouts expire even though
no further progress is possible. The WoW and suspend waits are on the
suspend and resume paths, where these delays consume watchdog budget.

Add the missing completions to ath10k_core_wake_all_waiters() so the
callers are released immediately.

peer_delete_done is not otherwise reinitialized before every wait.
A completion left signaled by recovery would therefore make a later
peer-delete wait return immediately. Reinitialize it before sending
each peer-delete command. Introduce ath10k_peer_delete_start() that
bundles reinit_completion() with ath10k_wmi_peer_delete() and use it
from all three call sites, so the reinit-before-send pattern is
applied in one place.

Tested-on: QCA6174 hw3.2 PCI WLAN.RM.4.4.1-00288-QCARMSWPZ-1
Tested-on: QCA6174 hw3.2 SDIO WLAN.RMH.4.4.1-00189

Signed-off-by: Kang Yang <kang.yang@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath10k/core.c |  5 +++++
 drivers/net/wireless/ath/ath10k/mac.c  | 14 ++++++++++----
 2 files changed, 15 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/ath/ath10k/core.c b/drivers/net/wireless/ath/ath10k/core.c
index e907ca1aed3e..f47727d461e3 100644
--- a/drivers/net/wireless/ath/ath10k/core.c
+++ b/drivers/net/wireless/ath/ath10k/core.c
@@ -2542,7 +2542,12 @@ static void ath10k_core_wake_all_waiters(struct ath10k *ar)
 	complete(&ar->install_key_done);
 	complete(&ar->vdev_setup_done);
 	complete(&ar->vdev_delete_done);
+	complete(&ar->peer_delete_done);
+	complete(&ar->target_suspend);
+	complete(&ar->wow.wakeup_completed);
+	complete(&ar->peer_stats_info_complete);
 	complete(&ar->thermal.wmi_sync);
+	complete(&ar->wmi.radar_confirm);
 	complete(&ar->bss_survey_done);
 	wake_up(&ar->htt.empty_tx_wq);
 	wake_up(&ar->wmi.tx_credits_wq);
diff --git a/drivers/net/wireless/ath/ath10k/mac.c b/drivers/net/wireless/ath/ath10k/mac.c
index a51eb070d987..576262d0ab6d 100644
--- a/drivers/net/wireless/ath/ath10k/mac.c
+++ b/drivers/net/wireless/ath/ath10k/mac.c
@@ -837,13 +837,19 @@ static int ath10k_mac_set_rts(struct ath10k_vif *arvif, u32 value)
 	return ath10k_wmi_vdev_set_param(ar, arvif->vdev_id, vdev_param, value);
 }
 
+static int ath10k_peer_delete_start(struct ath10k *ar, u32 vdev_id, const u8 *addr)
+{
+	reinit_completion(&ar->peer_delete_done);
+	return ath10k_wmi_peer_delete(ar, vdev_id, addr);
+}
+
 static int ath10k_peer_delete(struct ath10k *ar, u32 vdev_id, const u8 *addr)
 {
 	int ret;
 
 	lockdep_assert_held(&ar->conf_mutex);
 
-	ret = ath10k_wmi_peer_delete(ar, vdev_id, addr);
+	ret = ath10k_peer_delete_start(ar, vdev_id, addr);
 	if (ret)
 		return ret;
 
@@ -5893,7 +5899,7 @@ static int ath10k_add_interface(struct ieee80211_hw *hw,
 err_peer_delete:
 	if (arvif->vdev_type == WMI_VDEV_TYPE_AP ||
 	    arvif->vdev_type == WMI_VDEV_TYPE_IBSS) {
-		ath10k_wmi_peer_delete(ar, arvif->vdev_id, vif->addr);
+		ath10k_peer_delete_start(ar, arvif->vdev_id, vif->addr);
 		ath10k_wait_for_peer_delete_done(ar, arvif->vdev_id,
 						 vif->addr);
 	}
@@ -5955,8 +5961,8 @@ static void ath10k_remove_interface(struct ieee80211_hw *hw,
 
 	if (arvif->vdev_type == WMI_VDEV_TYPE_AP ||
 	    arvif->vdev_type == WMI_VDEV_TYPE_IBSS) {
-		ret = ath10k_wmi_peer_delete(arvif->ar, arvif->vdev_id,
-					     vif->addr);
+		ret = ath10k_peer_delete_start(arvif->ar, arvif->vdev_id,
+					       vif->addr);
 		if (ret)
 			ath10k_warn(ar, "failed to submit AP/IBSS self-peer removal on vdev %i: %d\n",
 				    arvif->vdev_id, ret);

-- 
2.34.1


