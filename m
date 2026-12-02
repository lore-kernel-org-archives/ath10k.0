Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AFDA60A3801
	for <ath10k@archiver.kernel.org>; Wed,  2 Dec 2026 06:09:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PncCqiUI;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eOftoGmc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hqc0+HOc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=6VxbtPPCBtGly8Cga0G0FgU3rFDvpr01D7p88cVxt5w=; b=PncCqiUI/T3V4l
	zLnDt3nwglfTccHhrnlkit1mgNSZnlCRv9jmc6MQx/TYY5FCfal4BqN6kvvDanzIkPdPnXWE22XJV
	W/1jpX0GYC5JFgTywaWdepMnW9hOmFoXR5xTPvG08AN+ZU1Yg2IkJ+dLKlk0423AeTG0PvStvc4Fg
	mCuNSm2Nb9xWUCuMCnroWs5R/PD3I3HRb3u+SY5E23j4wCYrPKJkOgljCeaKpPbbbgraR9yzJ22nZ
	/drP+KEs6eMAsRMb1C/bzi7dfVAWmYLlyNgzt+NG/9HUDi9ZBwjoKLfEK2A0LD192/JZpoVfOSU1d
	s39/YV+vGBGcXeDfvr0Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYdX8-0000000ALtL-1Osj;
	Wed, 02 Dec 2026 06:09:38 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYdX4-0000000ALnR-2IHN
	for ath10k@lists.infradead.org;
	Wed, 02 Dec 2026 06:09:35 +0000
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B22uJcA3302427
	for <ath10k@lists.infradead.org>; Wed, 2 Dec 2026 06:09:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	6VxbtPPCBtGly8Cga0G0FgU3rFDvpr01D7p88cVxt5w=; b=eOftoGmcgVT0cBQp
	sxxNmVFG86o7KCntp3bLgFymIDwQNlkulkeDvNqR5qrk3js5CZ9uDiSnjiQKT/Lb
	4d+i6Qo/XvxYgRk2NWURTWA7z0KEII/7go/t4NM9jx49h63wzQ7+Ii/AJNgl+2lg
	wdEnJp5EmUG/DZxqoinl3GodzFr4qxc1lrAd7dgevciZfHi+B1b8FQ7nrdQZVgf3
	wulR6RxTtbgxeixPeB1vbWq1sRNSnZXMqJvNTF19B7ckH5JSgBGhHyzCCPxhdKPS
	s4FkvU6hBIKxSaNd7Nl0EzyyEPEJ2O1pkD7AAnn3LljzlJTY8zk0+U8Gnjgodv8I
	IbbsQw==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4m9hytp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath10k@lists.infradead.org>; Wed, 02 Dec 2026 06:09:33 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-383ec96a7deso15021140eec.1
        for <ath10k@lists.infradead.org>; Tue, 01 Dec 2026 22:09:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796191772; x=1796796572; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6VxbtPPCBtGly8Cga0G0FgU3rFDvpr01D7p88cVxt5w=;
        b=hqc0+HOc059BYP8RlOFMSuzmedtNea2w3z3w2M3ZEVUJdlmMK/lCAxbP7WI7j0vpZ+
         dMy1qPV196LibR2LlQnBswiCd0/e0ORWBTbDp4mKLvUEXyHyAmq6EKPIVFmc7ky2YVca
         SMTPbxpWJScKBriK5GeddTeTfcnPV9TuwlXFCGJDwo4fx829vabkVbsqInw4RBtwxJtQ
         qfC9HOEaofqWuCluZPbWF4Pi4dPmvyxKGgHRCVEvfINu5oUuNRtGxBYMzfETLn9hknR6
         fGvieNEGlaFkpQV5+eNcv/roryk7zuZDxuRMYB+ldlZQNhWZO2Q3j5zGUZb89okrPS0y
         iboQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796191772; x=1796796572;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6VxbtPPCBtGly8Cga0G0FgU3rFDvpr01D7p88cVxt5w=;
        b=vQDOxRGAvuma+Pb5PFcx/AChqyqoIzwzHlswJqqJeRMUX2iDLAROJhkSV4tcEbY0xe
         tSIiU2Ftv21tUsJ+TLwqpr1FcIvlSHew1HCMUVY44f+nk25y1Zey8f3V/KlD0dhaMe7x
         v3cEMqSUO/HRrCstZzJEJBxg9L6T7EmbuYeLnreEsW4F0y28LmYAV9jIIqqExkBWRVpT
         IclXBk21H8dUBjypZRKrF2DgG/3angTQ1YysmQonZRyzuwcOGPvxmSZSgpT6jAloF8rr
         GeDIOzV/zR0S0/eRLULCrWmtD2OqpRLPmWa01DQOs6LsUihKHY6lhmcAj0dteO+7vCdE
         AZ9Q==
X-Forwarded-Encrypted: i=1; AL+hErEE1s7xqrgJG4vbiRx+z6+1Bk3gwOBO/Dwcg0IJ0l6lueK7v6tgKe62HwOgC0fKwooVElfGFpg=@lists.infradead.org
X-Gm-Message-State: APuU4Z/ekNVwBTw/Gp5R7lZJrDE08sk62Mf6aFjlTAlEyg/+wNafLJcA
	zRcU3mPHSK5tEQ9udniePGL4osD4E43WnSArDqe442Wc+CC+CP/lbk7eUjc7jTgM+UQMNItBhRP
	B2p9HETsaAJN1q0xJ0eQuSF1Bl917EGph3/PME5OoSQakHkTKuVtX2h62ojW5L2EF
X-Gm-Gg: AZFdTZfNrt4UP3ZDTd1GEKIQAIyILUDT5M4G30UkIxEQbnD//bDfxnbSnVSP5+W2hQi
	2jKURM7VuNKxcXygoTgDQgqFgtZGZoKtS6V1Sbqc89IELcvwm5qEm0Y4QRMRR/S4GDuSnQQTCC5
	Qzw4YNbr2jYrc549UYAmJVDu8Yw3SLm7rNYfSSLTPL5wt/SzVi9zRgFR4U4C8wX+0OZ6jxogzyR
	rLp7dSuqDCt1BX8VPrhoMT7tQ5HTFmBIBbgBndjjoTTj0TluxXZk6BytOZ5YATRzSYjYpDdiSrN
	Vmp2t+ozhr1BozQu9eNbEq7rCLkkV1UKdX+/ocGVlOV1MDOQJ8J9IGGzqpFuVzclo4NfW1xnmBv
	gMo6jxyxzJ6Eygsf/KOq1UlB+ANJa3IV/yyf2TwKMKabFkPKIWF6BSiXzz1sMRrH8Fwy1xsGjfK
	tCtBgIE34QIqJOT3TPzUzLDRAC
X-Received: by 2002:a05:7301:5093:b0:36a:31b2:8643 with SMTP id 5a478bee46e88-386992b3f3bmr34959825eec.38.1796191772382;
        Tue, 01 Dec 2026 22:09:32 -0800 (PST)
X-Received: by 2002:a05:7301:5093:b0:36a:31b2:8643 with SMTP id 5a478bee46e88-386992b3f3bmr34959798eec.38.1796191771797;
        Tue, 01 Dec 2026 22:09:31 -0800 (PST)
Received: from hu-kangyang-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm145065345eec.11.2026.12.01.22.09.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 22:09:31 -0800 (PST)
From: Kang Yang <kang.yang@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 22:09:16 -0800
Subject: [PATCH ath-next v5 07/12] wifi: ath10k: remove now-unused
 driver_recovery completion
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-recovery-v4-v5-7-f980968eec16@oss.qualcomm.com>
References: <20261201-recovery-v4-v5-0-f980968eec16@oss.qualcomm.com>
In-Reply-To: <20261201-recovery-v4-v5-0-f980968eec16@oss.qualcomm.com>
To: Jeff Johnson <jjohnson@kernel.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Cc: Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
        linux-wireless@vger.kernel.org, ath10k@lists.infradead.org,
        linux-kernel@vger.kernel.org, Kang Yang <kang.yang@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796191762; l=3614;
 i=kang.yang@oss.qualcomm.com; s=20260921; h=from:subject:message-id;
 bh=iW277X+oKdHGOWxJ/uDADp/Ua/f9kL0SpOHKT9Ryu2A=;
 b=zly35C6azX6D8IXl0ijmWs8FkcQ4yZbf+Cg9VQ2mnW1SDtLiBcPoJG49/7ScHQG8LK1/mhhqs
 DKxZNnrAz50DU8v+VVgUIxkti5+XxwqWGJXtbn9yHm0AUHyXrYh+DHZ
X-Developer-Key: i=kang.yang@oss.qualcomm.com; a=ed25519;
 pk=qz684ZqyU2kfjPKl3UVYeUcHg1oCLfFIhi0n3vK+MFk=
X-Proofpoint-GUID: w2AP0IdfRPWymlqsuFl05jwjvNPVxp_f
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAyNCBTYWx0ZWRfX5m6AiNkKj6Ln
 uRUUDRg6ahTh5qEsA3aF3ByXtdY1lZltmQIYTyVvddozTWtOgTvqQs7Qz+Hluk/n2zdl0w6wtFi
 WyTi/oqNBbt3ZYupV26SAgJjSwxOaUk=
X-Authority-Analysis: v=2.4 cv=Y+1tIReN c=1 sm=1 tr=0 ts=6b0fb61d cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=HZkGnB099KwaTsmUmn8A:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-ORIG-GUID: w2AP0IdfRPWymlqsuFl05jwjvNPVxp_f
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAyNCBTYWx0ZWRfXykLIoiL0WK15
 l7vGzmuaN092bzQhKU4F84mCYV51/aUX15YH1XBMzGc0z0dSg+ejXvjhnOMlwQ3NcTmzUZZmZfY
 VWEIKZGo4MY+Gdy8STyLy1dGoAKg6ceitfmpikv7aqgK0pf17bx/xV/pYl2VO8djySpR8eMVTOY
 XFbhTReQCpUZLxgYCrnE6TS1Kif6/+7QBaUnciHBBBgXqNTCUP1Sg+0Oi7onxFXCOuOL+ivJjdA
 Axo3wh4bj6TKqb36TqlI2Aak8SjjCyH2eHYvz9t/zaetJiOGJkZIXnBXOxnwegcsYw+OZqP6/Ug
 fZfwEhckxjRu1K2PuqT+I6GCE6bazi98ypqAVeRAGOxOjbdTwrOTvnSL9dpIyUTv/VpCznGpwa5
 I1FCcL2BM/FINm4ZCeQMogQ+VzvxBfZr1EXedlWEY3btnh9+q4rH6mXm5b44MTnTsfTrnVRikYF
 L81al9oofcAidS96Vcg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_01,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 spamscore=0 adultscore=0 lowpriorityscore=0 impostorscore=0
 malwarescore=0 priorityscore=1501 suspectscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020024
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_220934_805689_2F7659B2 
X-CRM114-Status: GOOD (  14.86  )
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

The recovery monitor no longer waits on driver_recovery, leaving the
SNOC remove path as its only remaining user.

SNOC removal only needs to ensure that restart_work and
recovery_check_work have stopped before their resources are freed.
cancel_work_sync() and cancel_delayed_work_sync() already provide
that synchronization.

Use the work cancellation helpers in the SNOC remove path, then
remove the unused driver_recovery completion and its initialization
and completion calls.

Tested-on: QCA6174 hw3.2 PCI WLAN.RM.4.4.1-00288-QCARMSWPZ-1
Tested-on: QCA6174 hw3.2 SDIO WLAN.RMH.4.4.1-00189

Signed-off-by: Kang Yang <kang.yang@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath10k/core.c | 3 ---
 drivers/net/wireless/ath/ath10k/core.h | 1 -
 drivers/net/wireless/ath/ath10k/mac.c  | 1 -
 drivers/net/wireless/ath/ath10k/snoc.c | 8 ++++----
 4 files changed, 4 insertions(+), 9 deletions(-)

diff --git a/drivers/net/wireless/ath/ath10k/core.c b/drivers/net/wireless/ath/ath10k/core.c
index c3d1765e852c..6a6a5ea25cb5 100644
--- a/drivers/net/wireless/ath/ath10k/core.c
+++ b/drivers/net/wireless/ath/ath10k/core.c
@@ -2631,8 +2631,6 @@ static void ath10k_core_restart(struct work_struct *work)
 	struct ath10k *ar = container_of(work, struct ath10k, restart_work);
 	int ret;
 
-	reinit_completion(&ar->driver_recovery);
-
 	set_bit(ATH10K_FLAG_CRASH_FLUSH, &ar->dev_flags);
 
 	/* Place a barrier to make sure the compiler doesn't reorder
@@ -3733,7 +3731,6 @@ struct ath10k *ath10k_core_create(size_t priv_size, struct device *dev,
 	init_completion(&ar->scan.completed);
 	init_completion(&ar->scan.on_channel);
 	init_completion(&ar->target_suspend);
-	init_completion(&ar->driver_recovery);
 	init_completion(&ar->wow.wakeup_completed);
 
 	init_completion(&ar->install_key_done);
diff --git a/drivers/net/wireless/ath/ath10k/core.h b/drivers/net/wireless/ath/ath10k/core.h
index 3e4d19289de1..74a1a6567bbb 100644
--- a/drivers/net/wireless/ath/ath10k/core.h
+++ b/drivers/net/wireless/ath/ath10k/core.h
@@ -1061,7 +1061,6 @@ struct ath10k {
 	} hif;
 
 	struct completion target_suspend;
-	struct completion driver_recovery;
 
 	const struct ath10k_hw_regs *regs;
 	const struct ath10k_hw_ce_regs *hw_ce_regs;
diff --git a/drivers/net/wireless/ath/ath10k/mac.c b/drivers/net/wireless/ath/ath10k/mac.c
index 576262d0ab6d..b79f12103d3a 100644
--- a/drivers/net/wireless/ath/ath10k/mac.c
+++ b/drivers/net/wireless/ath/ath10k/mac.c
@@ -8183,7 +8183,6 @@ static void ath10k_reconfig_complete(struct ieee80211_hw *hw,
 		ath10k_info(ar, "device successfully recovered\n");
 		ar->state = ATH10K_STATE_ON;
 		ieee80211_wake_queues(ar->hw);
-		complete(&ar->driver_recovery);
 
 		if (ar->hw_params.hw_restart_disconnect) {
 			list_for_each_entry(arvif, &ar->arvifs, list) {
diff --git a/drivers/net/wireless/ath/ath10k/snoc.c b/drivers/net/wireless/ath/ath10k/snoc.c
index 8f171ab6f4de..1ec58ec1029b 100644
--- a/drivers/net/wireless/ath/ath10k/snoc.c
+++ b/drivers/net/wireless/ath/ath10k/snoc.c
@@ -1916,10 +1916,10 @@ static void ath10k_snoc_remove(struct platform_device *pdev)
 
 	ath10k_dbg(ar, ATH10K_DBG_SNOC, "snoc remove\n");
 
-	reinit_completion(&ar->driver_recovery);
-
-	if (test_bit(ATH10K_SNOC_FLAG_RECOVERY, &ar_snoc->flags))
-		wait_for_completion_timeout(&ar->driver_recovery, 3 * HZ);
+	if (test_bit(ATH10K_SNOC_FLAG_RECOVERY, &ar_snoc->flags)) {
+		cancel_work_sync(&ar->restart_work);
+		cancel_delayed_work_sync(&ar->recovery_check_work);
+	}
 
 	ath10k_snoc_free_resources(ar);
 }

-- 
2.34.1


