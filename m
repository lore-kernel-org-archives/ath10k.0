Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31533606A33E
	for <ath10k@archiver.kernel.org>; Wed,  2 Dec 2026 06:09:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Q/eUKnZq;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jWq5DxLx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hncyjJLl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=c6EXx1N6c9VUJlv8Dir2o845MT0G3EZpvExkdwrRHI0=; b=Q/eUKnZqPiehqF
	2M431ZfIRXILgiK2/HlVS3mhZIV5aXAG24esUdeXCC74fblUfKExP9/eEh4POJJgowdE10BKvfbsW
	FcDudkgw76avZzMwkchtgGxL/16n2zf55L1atK8XcAoG/WA0f1sGRdnvVjHsxn5Gi6UJo3QVDI63Q
	ryqcfOWULG1MXXZpkRxTN1Sw0CtJ2tdxHFWpVRPzMqeWn7x3qxp3/LwC9VCNoMOtbNA6zlS0lC/JS
	JT8iqbNyUCjdi34EfnTICT4TUOqyVBX3pzbTy9HC/er0sM//N93zSAhI/ZKlVKQ3CS5CrXVVYywoE
	FB6vqhf/4P2h7Y1cV/+g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYdX0-0000000ALi1-1b9D;
	Wed, 02 Dec 2026 06:09:30 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYdWx-0000000ALfx-3NCO
	for ath10k@lists.infradead.org;
	Wed, 02 Dec 2026 06:09:29 +0000
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B22txqc2665459
	for <ath10k@lists.infradead.org>; Wed, 2 Dec 2026 06:09:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	c6EXx1N6c9VUJlv8Dir2o845MT0G3EZpvExkdwrRHI0=; b=jWq5DxLxxlESxXku
	sVnhxmqxj8jS2DZCcs07eB5zR7/IxoB8D3G3XYX2/vVEYJt0pUBIqAf5aMsLrhw/
	sBtZekPr4emwbzCTBC5ae4l9IVcejA3WUHZTMW8N3SLrbSqhu/Z7/NeuXnOaIInO
	g160z7hYny6dEZZPSFhxhlAFC1DJDuts/mzRutRieo8rWaMnJSspGq/W3BSatxLV
	eEjFfADXOtU4kKTbu+h4DHkIfkw/hi5L4G74ZEGMV6Ov2GTkX2r6lgaRKNo7zGwF
	1wvPWx/fmXN2Dd5llx0JgPLD1/F1Au54IgILYgdx+b57mcJ6o6qPs9acn20ciK/8
	6tIJZg==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4m921va-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath10k@lists.infradead.org>; Wed, 02 Dec 2026 06:09:27 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-3854627c1c8so16272309eec.1
        for <ath10k@lists.infradead.org>; Tue, 01 Dec 2026 22:09:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796191767; x=1796796567; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c6EXx1N6c9VUJlv8Dir2o845MT0G3EZpvExkdwrRHI0=;
        b=hncyjJLleBMAQRjSWyetnIUpnGSh18gvE7b0BsS1WS+j3BTS97gnMO2ha/huEMrehv
         8XVD8ae4AnmYiwKVWklYcvT68BmZZ8sS7Hx+2QOsEiQaifSoshJAUdycrxcMDYLmkQ38
         C0wJ3XYWSEinZyGa6RFDWvj1JVvExX+qa51H+DX3KSuv27Se8ocNSg6FrdzcPIdbf5Y6
         UcZMKBqvc7EB/YCFgjZhiZStK9TyHyVAFBvI7GKYb0Su5+kRRMmowVc61CW9sKXyrGaJ
         ItxO8/35BxqpBRRfnHeCyemqf6h5+sL6kn9BtFNg0HQMqMMHRurzkFEs4ZvE8PXm12in
         Fadg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796191767; x=1796796567;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=c6EXx1N6c9VUJlv8Dir2o845MT0G3EZpvExkdwrRHI0=;
        b=eWrluT4a77G0/hD0NXdMT3TD1tGr6qRjujpzym06mtCHRu1ewfC0RHvXnMnHt3gUni
         AObqBc0z97VxI3dkaDsP7QfAtl9QzCQ2VCLO+Q2unVwzjgleERLdq6ncfTmqmjyotOHE
         pbo5OXdv/8cYw0Qq4pgehjcyFaXNSwsLsfwS7OdJE7DqoHXWA9ZP2zDwk1/unoY6x2fn
         WAVY9gmYKRrxm9Unw4YhQCQt782iWqI5IRqVrhgpMfyFwMWAYDo3WDZlMUiCg4WVhZTN
         a8Wykcd0iweeBcu66xYSqwHDzXVrTbom5G+zHC0LN6aOPDV7JZhwoZZb8TFgEf/BunVi
         9baw==
X-Forwarded-Encrypted: i=1; AL+hErFhgYO3q8PgdUNh6IB7iOyc3Bq6UaPzdk92JuFdA7flFx9pn68YbBXzNA1TKgpKyhiS4Xe692U=@lists.infradead.org
X-Gm-Message-State: APuU4Z8HP3nXsBVFWh5Eq/iz1XcfdSLNhQM2I7+rKNQeCkFhPbkeBa6z
	xMekP/JVpnN0nt61cYz2U71ZQRDb4pAr8H+JfmsU+HMnuLYsBui5dhYCr5uhpLHj37MdWDpSKIh
	W9z0m783EPtBtmts7gM7gdj7Pw848nwhiIyckiGvTCnU36UEZigUpNElPtAkETXjP
X-Gm-Gg: AZFdTZcSfpSwRAc9aCfMTQR8TPAL+jMAgztpCtRuxTmEMWRNelkFrQ6iLFlaupXICWr
	Zsnddu1Y2ma+kuw/UTLdi9PceFVp6hKRYELBkuPcQzJnp31tcryJWDyJ8BxHSZk0q+DWPcIhzX9
	Ipwf5z8kQVVdSilC39KKno+5l5xn8s/u3tfaX7mD6/ntR3PmwfWhnnjA2DucBwbtOfVfCIixbbm
	R3pFNaIdJf7s+xRM9cmnfjtuHR2Zf+QsgPiBReraTI5WotSd5lbG4mP2fpOH4CsCev2uWxnnu9C
	wHjMy4t/S0hz7aeLLvU97Rgf4/jTlzw/E9PEqAAkcx0Qyes/X6fXiqGx+WdvmJ81tDOgNjxNioY
	L5SB310AzugpmxEw6ywYVg6QhtMMJDoPZHPjXBCBbZ8wpZ8DKoyZYCGpOfbD864vArFL/MxuU2k
	ohXGHOAoHHLo44w4AJC6HTcLWc
X-Received: by 2002:a05:693c:8843:b0:386:b526:251e with SMTP id 5a478bee46e88-386b52637c1mr26748498eec.10.1796191766394;
        Tue, 01 Dec 2026 22:09:26 -0800 (PST)
X-Received: by 2002:a05:693c:8843:b0:386:b526:251e with SMTP id 5a478bee46e88-386b52637c1mr26748484eec.10.1796191765891;
        Tue, 01 Dec 2026 22:09:25 -0800 (PST)
Received: from hu-kangyang-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm145065345eec.11.2026.12.01.22.09.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 22:09:25 -0800 (PST)
From: Kang Yang <kang.yang@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 22:09:11 -0800
Subject: [PATCH ath-next v5 02/12] wifi: ath10k: replace the recovery
 failure count with a single deadline
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-recovery-v4-v5-2-f980968eec16@oss.qualcomm.com>
References: <20261201-recovery-v4-v5-0-f980968eec16@oss.qualcomm.com>
In-Reply-To: <20261201-recovery-v4-v5-0-f980968eec16@oss.qualcomm.com>
To: Jeff Johnson <jjohnson@kernel.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Cc: Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
        linux-wireless@vger.kernel.org, ath10k@lists.infradead.org,
        linux-kernel@vger.kernel.org, Kang Yang <kang.yang@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796191762; l=6094;
 i=kang.yang@oss.qualcomm.com; s=20260921; h=from:subject:message-id;
 bh=3SLVxsYBazuy6smjII4OCoyEoscFXssA+0o7dPQE0gU=;
 b=zT/2XUdYfYWFmmwY9SOsQedsqBuAdmPez3U1+n71BwBP4iFlLRfUjQr3qohFOJEzdFhnS5v2n
 1pqKUqN0gYXAAN8JBN2F1+YVSjyRabVzAwWOAU6GVsVR96UTlWkwVWs
X-Developer-Key: i=kang.yang@oss.qualcomm.com; a=ed25519;
 pk=qz684ZqyU2kfjPKl3UVYeUcHg1oCLfFIhi0n3vK+MFk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAyNCBTYWx0ZWRfX6kCLt63GUizK
 z3RrCgYZomWTJLP9WMOIZz7mg/iddlVns3f16VRFa17vp7hT2TQGPCwoKp4Bc25uWOPBHSGF8wE
 NSGlw9YRR2dMD7D6tQ9u40nDEQL2l1vlcYtftB+rc5ACLLZhYecQYGZNyuwoRUYYILPj3EFURFe
 GmXSAN1opd0uPj32b+PmFe4D+wSTUkfK1QHblOAWGU7BJO6cKqmBE7HyHPmPsbIyw6XDeCtDB5G
 Vh9jU4yMt63/Iyu15hFEDAu473v9bQHLEymOvoouboHCrh2y38sw1vl46Hmbvy4PR7pvzPiTNkd
 WVD+elM7BfiYmNJewzpaAFLOMUdhYVSYJ3qcox3S2p5aA5K4L5qWqeUu9s0YLVJI8fQmsb5hEge
 JwGCcgK8FpK/4efNJQbl5mSp4k2AEV5fIo+q1A1qDEGct7Ep8h/wPd5Fc3QL9Tyfaepznlpy8PE
 mYGTBJE3onNfoSVgVlQ==
X-Authority-Analysis: v=2.4 cv=S/ZMU4sP c=1 sm=1 tr=0 ts=6b0fb617 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=XYBpr08n-QOV9fPM5ogA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAyNCBTYWx0ZWRfX0qNvsUE3n7mr
 rIk/OPFFPo+5PggEzemiKOODudwke58u5faFGyMzscn/KBUdUFrnPGjEN+HaNXsokHlrme+V2AW
 SVvv7YJL/7ulwRA1g/Mj4rLyomQwBfk=
X-Proofpoint-ORIG-GUID: MA5zYEgfbibtb_AdSwIkBPCVbogGPqxf
X-Proofpoint-GUID: MA5zYEgfbibtb_AdSwIkBPCVbogGPqxf
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_01,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 suspectscore=0 lowpriorityscore=0
 bulkscore=0 spamscore=0 malwarescore=0 phishscore=0 clxscore=1015
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020024
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_220927_856311_6D8096F6 
X-CRM114-Status: GOOD (  22.27  )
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

The recovery monitor re-arms itself every ATH10K_RECOVERY_TIMEOUT_HZ
(5 s) and counts the expirations in fail_cont_count, declaring the
device WEDGED once the count reaches ATH10K_RECOVERY_MAX_FAIL_COUNT (4).
Nothing restarts restart_work between those expirations, so the count
only measures how long the single pending recovery has been running:
4 x 5 s = 20 s.

Replace it with a one-shot delayed work armed by
ath10k_core_start_recovery() for the full 20 s. If pending_recovery is
still set when it fires, recovery did not complete and the device is
marked WEDGED. The monitor is still cancelled when recovery completes
or the device is stopped.

In ath10k_reconfig_complete(), move cancel_delayed_work_sync() and
the pending_recovery reset in front of the RESTARTED check. The monitor
runs on its own timeline, so after an unsuccessful recovery the state
has already been set to WEDGED and the monitor may still be scheduled.
Cancelling it up front also pairs the monitor cancellation with the
pending_recovery reset so neither can race with a late expiration.

This drops fail_cont_count, its resets in ath10k_core_start_recovery(),
ath10k_stop() and ath10k_reconfig_complete(), and the self re-arming.
The time allowed for recovery to complete is unchanged.

Tested-on: QCA6174 hw3.2 PCI WLAN.RM.4.4.1-00288-QCARMSWPZ-1
Tested-on: QCA6174 hw3.2 SDIO WLAN.RMH.4.4.1-00189

Signed-off-by: Kang Yang <kang.yang@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath10k/core.c | 24 ++++--------------------
 drivers/net/wireless/ath/ath10k/core.h |  5 +----
 drivers/net/wireless/ath/ath10k/mac.c  | 15 ++++++---------
 3 files changed, 11 insertions(+), 33 deletions(-)

diff --git a/drivers/net/wireless/ath/ath10k/core.c b/drivers/net/wireless/ath/ath10k/core.c
index ab461aaf5c01..b617066df652 100644
--- a/drivers/net/wireless/ath/ath10k/core.c
+++ b/drivers/net/wireless/ath/ath10k/core.c
@@ -2537,31 +2537,17 @@ static void ath10k_core_recovery_check_work(struct work_struct *work)
 {
 	struct ath10k *ar = container_of(work, struct ath10k,
 					 recovery_check_work.work);
-	int fail_count;
 
 	if (ar->state == ATH10K_STATE_WEDGED)
 		return;
 
-	/*
-	 * Pure monitor: only ath10k_core_start_recovery() starts a fresh
-	 * cycle. Bail if there is nothing in flight.
-	 */
+	/* Deadline monitor: bail if no recovery is in flight. */
 	if (!atomic_read(&ar->pending_recovery))
 		return;
 
-	/* Record the continuous recovery fail count when recovery is late. */
-	fail_count = atomic_inc_return(&ar->fail_cont_count);
-
-	if (fail_count >= ATH10K_RECOVERY_MAX_FAIL_COUNT) {
-		ath10k_err(ar, "consecutive fail %d times, will shutdown driver!",
-			   fail_count);
-		ar->state = ATH10K_STATE_WEDGED;
-		return;
-	}
-
-	/* Recovery still in flight; check again later. */
-	queue_delayed_work(ar->workqueue_aux, &ar->recovery_check_work,
-			   ATH10K_RECOVERY_TIMEOUT_HZ);
+	ath10k_err(ar, "recovery did not complete in %u ms, will shutdown driver!\n",
+		   jiffies_to_msecs(ATH10K_RECOVERY_TIMEOUT_HZ));
+	ar->state = ATH10K_STATE_WEDGED;
 }
 
 void ath10k_core_start_recovery(struct ath10k *ar)
@@ -2574,8 +2560,6 @@ void ath10k_core_start_recovery(struct ath10k *ar)
 		return;
 	ath10k_dbg(ar, ATH10K_DBG_BOOT, "total recovery count: %d",
 		   ++ar->recovery_count);
-	/* Start a fresh failure budget; the last cycle may not have completed. */
-	atomic_set(&ar->fail_cont_count, 0);
 	/* Arm the monitor first; restart_work may cancel it. */
 	queue_delayed_work(ar->workqueue_aux, &ar->recovery_check_work,
 			   ATH10K_RECOVERY_TIMEOUT_HZ);
diff --git a/drivers/net/wireless/ath/ath10k/core.h b/drivers/net/wireless/ath/ath10k/core.h
index e8fcbef38ca6..2e100dd246e2 100644
--- a/drivers/net/wireless/ath/ath10k/core.h
+++ b/drivers/net/wireless/ath/ath10k/core.h
@@ -87,8 +87,7 @@
 				  IEEE80211_IFACE_SKIP_SDATA_NOT_IN_DRIVER)
 #define ATH10K_ITER_RESUME_FLAGS (IEEE80211_IFACE_ITER_RESUME_ALL |\
 				  IEEE80211_IFACE_SKIP_SDATA_NOT_IN_DRIVER)
-#define ATH10K_RECOVERY_TIMEOUT_HZ			(5 * HZ)
-#define ATH10K_RECOVERY_MAX_FAIL_COUNT			4
+#define ATH10K_RECOVERY_TIMEOUT_HZ			(20 * HZ)
 
 struct ath10k;
 
@@ -1213,8 +1212,6 @@ struct ath10k {
 
 	atomic_t pending_recovery;
 	unsigned int recovery_count;
-	/* continuous recovery fail count */
-	atomic_t fail_cont_count;
 
 	/* cycle count is reported twice for each visited channel during scan.
 	 * access protected by data_lock
diff --git a/drivers/net/wireless/ath/ath10k/mac.c b/drivers/net/wireless/ath/ath10k/mac.c
index c224d3db10f6..a51eb070d987 100644
--- a/drivers/net/wireless/ath/ath10k/mac.c
+++ b/drivers/net/wireless/ath/ath10k/mac.c
@@ -5430,7 +5430,6 @@ static void ath10k_stop(struct ieee80211_hw *hw, bool suspend)
 	cancel_delayed_work_sync(&ar->recovery_check_work);
 
 	/* Works are cancelled; clear stale recovery state for next start. */
-	atomic_set(&ar->fail_cont_count, 0);
 	atomic_set(&ar->pending_recovery, 0);
 }
 
@@ -8166,21 +8165,19 @@ static void ath10k_reconfig_complete(struct ieee80211_hw *hw,
 
 	mutex_lock(&ar->conf_mutex);
 
-	/* If device failed to restart it will be in a different state, e.g.
+	/* Cancel the monitor first so it cannot wedge a recovered device. */
+	cancel_delayed_work_sync(&ar->recovery_check_work);
+	atomic_set(&ar->pending_recovery, 0);
+
+	/*
+	 * If device failed to restart it will be in a different state, e.g.
 	 * ATH10K_STATE_WEDGED
 	 */
 	if (ar->state == ATH10K_STATE_RESTARTED) {
 		ath10k_info(ar, "device successfully recovered\n");
 		ar->state = ATH10K_STATE_ON;
 		ieee80211_wake_queues(ar->hw);
-
-		/* Cancel the monitor first so it cannot bump the count after reset. */
-		cancel_delayed_work_sync(&ar->recovery_check_work);
-
-		/* Clear recovery state. */
 		complete(&ar->driver_recovery);
-		atomic_set(&ar->fail_cont_count, 0);
-		atomic_set(&ar->pending_recovery, 0);
 
 		if (ar->hw_params.hw_restart_disconnect) {
 			list_for_each_entry(arvif, &ar->arvifs, list) {

-- 
2.34.1


