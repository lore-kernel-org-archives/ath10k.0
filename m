Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B3B1606A684
	for <ath10k@archiver.kernel.org>; Wed,  2 Dec 2026 06:09:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Xu3UENKg;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TroBQSid;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Jlafac3o
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=jgElazGdonkyNXYhBd02LaNAsoICmC7WqPnARIz4dOM=; b=Xu3UENKgMfFMOg
	PrkFQReGAEp+EkuLSmPm3SSzXCFc+Tm7Np5t7JS5UFjBPjC3Cn1fvWBD2k6ZLWxeb95h/vS5f/UGx
	QJ5JI645wXDL5MYsPSpvLNjH4aZmExzml7Ghs8QrZPJSx8S/cTJSOa+e7SR62k85widhcHhQuUsOM
	jkhjAyujyMK3c3ch5FRAjfb3F3Ry7KFKOiMeOVBEoPg+R6FZ9ESgtNtdTiXKWyVCBFC6tqQM8AdP3
	WneDUFVtFCllwNs0DBNA2qYfdlghPTWkerF1Ca//0MoxR9d49D0vtyfeSkRMGP9u7xOlX8GhqlRdk
	VBDkh24RYWVgxuMQTwmw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYdX0-0000000ALhe-0tZX;
	Wed, 02 Dec 2026 06:09:30 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYdWx-0000000ALf7-2H8X
	for ath10k@lists.infradead.org;
	Wed, 02 Dec 2026 06:09:28 +0000
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B22uA3L3048703
	for <ath10k@lists.infradead.org>; Wed, 2 Dec 2026 06:09:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	jgElazGdonkyNXYhBd02LaNAsoICmC7WqPnARIz4dOM=; b=TroBQSidEd2kROO0
	F8al93lQ4kImIyrRDj28nHNVqLkGTujLlU3v0EhaIWvZw+nfvL3sJXJsgTatEBDV
	IiPMmPTRM+CKmt7bO8KppDuB5hktzcGDiaVXjh2ulQ3Lh51MAT4eRxUAuDQZJ2tE
	2DM4B5y9n9HgBWiLKPBtNc8xH3bIm0owSH82OdwKz/ixnWHBNzs2xdKdYevF7zJJ
	FtGvu/v0NmgUihE3SiUawiUS71Sbs2FsRx9/7rpYkt+MNopvehNji5TS+Su+Zjuz
	h55A6QUWCca3YS674BLIWTUqthDVFpmIanHMUGLngRi4JJi/VGOjlbg6U+Xhdnvs
	8ifqfw==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja3aj2cy6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath10k@lists.infradead.org>; Wed, 02 Dec 2026 06:09:26 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso14801858eec.1
        for <ath10k@lists.infradead.org>; Tue, 01 Dec 2026 22:09:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796191766; x=1796796566; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jgElazGdonkyNXYhBd02LaNAsoICmC7WqPnARIz4dOM=;
        b=Jlafac3oY2mncStITwziTlijdsyCCqb+THA6IoBYiuM3zgCESpb+Wnkls1VPdeQOWG
         GwtOePSlbzqDO+O1wvkA2eL5eYmlWDSmEJmWugnuWMPlifXlao9/XPNI6I7EenDH2/o5
         WjfC++CtoatcnaUedHwhorEcTK2BS8Hx96a/bj43vqNFOi+z8CLBVJGHj2YF/SLtZzHg
         dCaXsod5HS+TAFoVY9XBqKd4+TSD+8XWLB0TVF4iSBtbUPUYZvgN3tD0qjfsTph8pfZJ
         Z9+yAtGt3wHGUW4X3+Bt9aQxzbDvp+op46kbqq56Y/Gru/QB68tuMWyM28XjlvtvQIAt
         6FpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796191766; x=1796796566;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jgElazGdonkyNXYhBd02LaNAsoICmC7WqPnARIz4dOM=;
        b=fmLAIYHLRAMtKhERWan0iPJMPvD7ehM3+/XjWRzxA3PfIhE2eA+d9JyvOe2FhIxsSr
         6XevsQHvzKOW81nnfBu77UJHgxKTaBERSjdePpjoeJaIY7PBT1FE8I7lZCUSEhy2VxiM
         COtwsxTiVhnbT7EY2KsHYfQ2H63c7iAXgCWKfeuFygzqkQbHwDHDzv2es5k0lVKW9l2e
         /986aqs6g4R9IrA5a8Lc1uCtF6aE/JSAKbScyXi+wiFl26nJBoWA/AJeXv+uDUQPu2rQ
         xeTCBMPhhlaRBLL3aWTHVBex/Gj+Rw9TXK8U7I/ftCLFp5gcmD3+e1SxGAkpHrb1Iou9
         xRHA==
X-Forwarded-Encrypted: i=1; AL+hErEa7s22I92p5WHuYpOKhXaxUFFsDsw4zB9HJ0TOoCKDskLSg68qB7LarjDa9uV8WYmklUr1gSE=@lists.infradead.org
X-Gm-Message-State: APuU4Z84HvIhrkhXL10KXNtBVu7Lnmnu/jyAjLIIRKNsg3lVncrKoJIb
	IamPhBgW0rEvRcd+h+qEQz6c4fla6noQHFuE/jUpjRbdA6IupWOOP/JBM6XZ95/C5X5g7D5v3l1
	B4h7uNELhZvg2d/4bECfMfL7uJtETVlwweeYuUZkeSbOZo/4KePrbqkxK1xmF/V0W
X-Gm-Gg: AZFdTZezN4VfEj8LOshPB5p4gKHr2zr/1TDtIoRxCS46A7pNIQJExHD9AU6XEVPnX56
	rk1z+RT/jLVj9YCm10BKspWupRe75tt2F76sK4IfM0Xdu1V23rAjO8BAjvCBJ32Wxtt39O+sQri
	zTqziax5Di6EUgGWzTJIsCoOBUNz3Keu+IbrL1Zzfxc/iul1pGOoWUUUmyN8VpGBBXIYX6x7xqg
	12hBEcMCAQvS91LeVLCH/gckQI49/+OgIRkZE/zWA76MkvGaN27Ou50sa0q34iS2MwPX/phGcRX
	EHabmVwD1faKywjqmqOWsKdJYrCrlEmlS1eTBrhNx+s2jmM/Zx51TS0GOxwDRSM9SUvU18JXU5i
	GQUv6ULNiKMcpmo1dg9L5kD40S1cZj1EToS7VRREh/kfiqD4CV6W1wAW/VmbOcy2BcYeR6WwfEk
	Vbb5zIuiSbi9HQ6IUtNwUOdOGo
X-Received: by 2002:a05:7301:6188:10b0:386:9ba8:2864 with SMTP id 5a478bee46e88-3869ba82acfmr31883343eec.0.1796191765335;
        Tue, 01 Dec 2026 22:09:25 -0800 (PST)
X-Received: by 2002:a05:7301:6188:10b0:386:9ba8:2864 with SMTP id 5a478bee46e88-3869ba82acfmr31883309eec.0.1796191764709;
        Tue, 01 Dec 2026 22:09:24 -0800 (PST)
Received: from hu-kangyang-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm145065345eec.11.2026.12.01.22.09.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 22:09:24 -0800 (PST)
From: Kang Yang <kang.yang@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 22:09:10 -0800
Subject: [PATCH ath-next v5 01/12] wifi: ath10k: fix SDIO aux workqueue
 starvation in recovery detection
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-recovery-v4-v5-1-f980968eec16@oss.qualcomm.com>
References: <20261201-recovery-v4-v5-0-f980968eec16@oss.qualcomm.com>
In-Reply-To: <20261201-recovery-v4-v5-0-f980968eec16@oss.qualcomm.com>
To: Jeff Johnson <jjohnson@kernel.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Cc: Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
        linux-wireless@vger.kernel.org, ath10k@lists.infradead.org,
        linux-kernel@vger.kernel.org, Kang Yang <kang.yang@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796191762; l=8263;
 i=kang.yang@oss.qualcomm.com; s=20260921; h=from:subject:message-id;
 bh=Uqq4lKNLTpbnKoMbWpSqx/w//V7MCIBKw9lvUK4hsC8=;
 b=wR/9X+++K5IBYHM1b/2QR4tGK6wP+z5RKdYbBnUTgAxr5r8vPr7ZFysSzAfGa0I8d6wsY4sDj
 upUFztMu3xvBg7u6+lTy1ja12yvfHp11G05A7pnSZaNe6ByvmAp5QYd
X-Developer-Key: i=kang.yang@oss.qualcomm.com; a=ed25519;
 pk=qz684ZqyU2kfjPKl3UVYeUcHg1oCLfFIhi0n3vK+MFk=
X-Authority-Analysis: v=2.4 cv=Y7xtIReN c=1 sm=1 tr=0 ts=6b0fb616 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=R-HyCTxOwtzRwdezAWwA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-GUID: 6EgtPCSFvL2eQDF1clUeHpC1ea7naEag
X-Proofpoint-ORIG-GUID: 6EgtPCSFvL2eQDF1clUeHpC1ea7naEag
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAyNCBTYWx0ZWRfXzzQ/fgOf9yTc
 EIxu0GFci4B6u95ub38RvZH3hvF1xUzZnUJIL1bbMcWDmpnGhtKpLseoSOaLzaVv32SkUyWpjvH
 xXTRgRipjnNkEio/cjn1Q7LJB/10iAA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAyNCBTYWx0ZWRfX6lFcL/ItNVVO
 NvbyBXHCG2fHKhcYVhTqk/MwBqYVOwEB8l5m5idWRFNGQOUzBuEdm5aH0AjjgpaKcCpcvbS/BER
 ZjMGpzj8ivv9+DnlovlhLriX234usLliibtd3LhmMqszinmQQf3BolN+e3iHexHHAQM/puEzoD4
 GBFRInfWHSg73BRoxOFi96xhNsfum59+7JJW86xVkbt2e7rU3uMzwyn7zEN0Sd/lr04IZzNVlyq
 6RT23MRzoDHFX/BcVc43VvyR8OZhG0vhyWjA6KnZVHmjlhALq3sUsnetlbPtcO7XwMjh+mqq7DD
 snBzLzO5D7WeJMFwM/F2WMhQBl25B8TB8Od/Rf6vHFB7O2LoRJhZER6Kh0EP4XqrDlmP0m5ry0M
 g/cX7PRnjAmCxUs9iCzM3wreZJS/j5xUNLD/3nBMXcBXhsBIZyYn5n2U/8mPCix4kc+zQDllEDd
 5bscoF5cOXVxmfycqHg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_01,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 suspectscore=0 malwarescore=0 clxscore=1015 spamscore=0
 phishscore=0 priorityscore=1501 impostorscore=0 adultscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020024
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_220927_624249_02A3C3D3 
X-CRM114-Status: GOOD (  27.49  )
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

Recovery monitoring runs on workqueue_aux, which is also
used by SDIO RX dispatch and WMI SERVICE_READY handling.

A single firmware crash may generate multiple recovery
triggers. Recovery detection currently handles each one by
waiting for recovery completion on workqueue_aux. On SDIO,
this blocks the same workqueue needed to deliver recovery
traffic, preventing recovery from completing.

As a result, otherwise recoverable firmware crashes fail
with:
  ctl_resp never came in (-110)

Treat duplicate triggers as part of the same recovery attempt. Use an
atomic compare-and-exchange on pending_recovery so only the first
trigger starts restart_work.

Convert the recovery monitor to self-rearming delayed work. While
recovery remains pending, the monitor periodically checks its state
without blocking workqueue_aux. Cancel the monitor when recovery
succeeds or the device is stopped.

The monitor is armed for every trigger, so ath10k_core_restart() must
also disarm it when the device is in ATH10K_STATE_OFF and there is
nothing to restart, for example because ath10k_start() failed after the
firmware crashed while booting. Otherwise the stale pending_recovery
blocks the next real recovery and the monitor eventually marks the
device WEDGED even though it is only not started. Clear it there, and
arm the monitor before queueing restart_work so the cancel cannot run
before the monitor is armed. This case was found by code inspection and
has not been reproduced.

Tested-on: QCA6174 hw3.2 PCI WLAN.RM.4.4.1-00288-QCARMSWPZ-1
Tested-on: QCA6174 hw3.2 SDIO WLAN.RMH.4.4.1-00189

Fixes: f35a07a4842a ("wifi: ath10k: move recovery check logic into a new work")
Signed-off-by: Kang Yang <kang.yang@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath10k/core.c | 71 +++++++++++++++++++---------------
 drivers/net/wireless/ath/ath10k/core.h |  2 +-
 drivers/net/wireless/ath/ath10k/mac.c  |  9 ++++-
 3 files changed, 49 insertions(+), 33 deletions(-)

diff --git a/drivers/net/wireless/ath/ath10k/core.c b/drivers/net/wireless/ath/ath10k/core.c
index 2aa18adb31cc..ab461aaf5c01 100644
--- a/drivers/net/wireless/ath/ath10k/core.c
+++ b/drivers/net/wireless/ath/ath10k/core.c
@@ -2535,48 +2535,51 @@ static int ath10k_init_hw_params(struct ath10k *ar)
 
 static void ath10k_core_recovery_check_work(struct work_struct *work)
 {
-	struct ath10k *ar = container_of(work, struct ath10k, recovery_check_work);
-	long time_left;
+	struct ath10k *ar = container_of(work, struct ath10k,
+					 recovery_check_work.work);
+	int fail_count;
 
-	/* Sometimes the recovery will fail and then the next all recovery fail,
-	 * so avoid infinite recovery.
-	 */
-	if (atomic_read(&ar->fail_cont_count) >= ATH10K_RECOVERY_MAX_FAIL_COUNT) {
-		ath10k_err(ar, "consecutive fail %d times, will shutdown driver!",
-			   atomic_read(&ar->fail_cont_count));
-		ar->state = ATH10K_STATE_WEDGED;
+	if (ar->state == ATH10K_STATE_WEDGED)
 		return;
-	}
 
-	ath10k_dbg(ar, ATH10K_DBG_BOOT, "total recovery count: %d", ++ar->recovery_count);
-
-	if (atomic_read(&ar->pending_recovery)) {
-		/* Sometimes it happened another recovery work before the previous one
-		 * completed, then the second recovery work will destroy the previous
-		 * one, thus below is to avoid that.
-		 */
-		time_left = wait_for_completion_timeout(&ar->driver_recovery,
-							ATH10K_RECOVERY_TIMEOUT_HZ);
-		if (time_left) {
-			ath10k_warn(ar, "previous recovery succeeded, skip this!\n");
-			return;
-		}
+	/*
+	 * Pure monitor: only ath10k_core_start_recovery() starts a fresh
+	 * cycle. Bail if there is nothing in flight.
+	 */
+	if (!atomic_read(&ar->pending_recovery))
+		return;
 
-		/* Record the continuous recovery fail count when recovery failed. */
-		atomic_inc(&ar->fail_cont_count);
+	/* Record the continuous recovery fail count when recovery is late. */
+	fail_count = atomic_inc_return(&ar->fail_cont_count);
 
-		/* Avoid having multiple recoveries at the same time. */
+	if (fail_count >= ATH10K_RECOVERY_MAX_FAIL_COUNT) {
+		ath10k_err(ar, "consecutive fail %d times, will shutdown driver!",
+			   fail_count);
+		ar->state = ATH10K_STATE_WEDGED;
 		return;
 	}
 
-	atomic_inc(&ar->pending_recovery);
-	queue_work(ar->workqueue, &ar->restart_work);
+	/* Recovery still in flight; check again later. */
+	queue_delayed_work(ar->workqueue_aux, &ar->recovery_check_work,
+			   ATH10K_RECOVERY_TIMEOUT_HZ);
 }
 
 void ath10k_core_start_recovery(struct ath10k *ar)
 {
-	/* Use workqueue_aux to avoid blocking recovery tracking */
-	queue_work(ar->workqueue_aux, &ar->recovery_check_work);
+	if (ar->state == ATH10K_STATE_WEDGED)
+		return;
+
+	/* SDIO raises several triggers per crash; only the first one wins. */
+	if (atomic_cmpxchg(&ar->pending_recovery, 0, 1) != 0)
+		return;
+	ath10k_dbg(ar, ATH10K_DBG_BOOT, "total recovery count: %d",
+		   ++ar->recovery_count);
+	/* Start a fresh failure budget; the last cycle may not have completed. */
+	atomic_set(&ar->fail_cont_count, 0);
+	/* Arm the monitor first; restart_work may cancel it. */
+	queue_delayed_work(ar->workqueue_aux, &ar->recovery_check_work,
+			   ATH10K_RECOVERY_TIMEOUT_HZ);
+	queue_work(ar->workqueue, &ar->restart_work);
 }
 EXPORT_SYMBOL(ath10k_core_start_recovery);
 
@@ -2655,6 +2658,9 @@ static void ath10k_core_restart(struct work_struct *work)
 		 * or if the crash happens during FW probing
 		 */
 		ath10k_warn(ar, "cannot restart a device that hasn't been started\n");
+		/* Nothing to restart; drop the stale pending_recovery. */
+		cancel_delayed_work(&ar->recovery_check_work);
+		atomic_set(&ar->pending_recovery, 0);
 		break;
 	case ATH10K_STATE_RESTARTING:
 		/* hw restart might be requested from multiple places */
@@ -3769,7 +3775,7 @@ struct ath10k *ath10k_core_create(size_t priv_size, struct device *dev,
 
 	INIT_WORK(&ar->register_work, ath10k_core_register_work);
 	INIT_WORK(&ar->restart_work, ath10k_core_restart);
-	INIT_WORK(&ar->recovery_check_work, ath10k_core_recovery_check_work);
+	INIT_DELAYED_WORK(&ar->recovery_check_work, ath10k_core_recovery_check_work);
 	INIT_WORK(&ar->set_coverage_class_work,
 		  ath10k_core_set_coverage_class_work);
 
@@ -3806,6 +3812,9 @@ EXPORT_SYMBOL(ath10k_core_create);
 
 void ath10k_core_destroy(struct ath10k *ar)
 {
+	cancel_work_sync(&ar->restart_work);
+	cancel_delayed_work_sync(&ar->recovery_check_work);
+
 	destroy_workqueue(ar->workqueue);
 
 	destroy_workqueue(ar->workqueue_aux);
diff --git a/drivers/net/wireless/ath/ath10k/core.h b/drivers/net/wireless/ath/ath10k/core.h
index dfee432615eb..e8fcbef38ca6 100644
--- a/drivers/net/wireless/ath/ath10k/core.h
+++ b/drivers/net/wireless/ath/ath10k/core.h
@@ -1207,7 +1207,7 @@ struct ath10k {
 
 	struct work_struct register_work;
 	struct work_struct restart_work;
-	struct work_struct recovery_check_work;
+	struct delayed_work recovery_check_work;
 	struct work_struct bundle_tx_work;
 	struct work_struct tx_complete_work;
 
diff --git a/drivers/net/wireless/ath/ath10k/mac.c b/drivers/net/wireless/ath/ath10k/mac.c
index 8e604697d6c2..c224d3db10f6 100644
--- a/drivers/net/wireless/ath/ath10k/mac.c
+++ b/drivers/net/wireless/ath/ath10k/mac.c
@@ -5427,7 +5427,11 @@ static void ath10k_stop(struct ieee80211_hw *hw, bool suspend)
 	cancel_work_sync(&ar->set_coverage_class_work);
 	cancel_delayed_work_sync(&ar->scan.timeout);
 	cancel_work_sync(&ar->restart_work);
-	cancel_work_sync(&ar->recovery_check_work);
+	cancel_delayed_work_sync(&ar->recovery_check_work);
+
+	/* Works are cancelled; clear stale recovery state for next start. */
+	atomic_set(&ar->fail_cont_count, 0);
+	atomic_set(&ar->pending_recovery, 0);
 }
 
 static int ath10k_config_ps(struct ath10k *ar)
@@ -8170,6 +8174,9 @@ static void ath10k_reconfig_complete(struct ieee80211_hw *hw,
 		ar->state = ATH10K_STATE_ON;
 		ieee80211_wake_queues(ar->hw);
 
+		/* Cancel the monitor first so it cannot bump the count after reset. */
+		cancel_delayed_work_sync(&ar->recovery_check_work);
+
 		/* Clear recovery state. */
 		complete(&ar->driver_recovery);
 		atomic_set(&ar->fail_cont_count, 0);

-- 
2.34.1


