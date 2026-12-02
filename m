Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBB49606A691
	for <ath10k@archiver.kernel.org>; Wed,  2 Dec 2026 06:09:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=z7XMWi34;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=i+kfPABY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ve/FVyMu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=xXz8LqeLynaGRcew6n40VonK9nBH6dIOUr7TkwS1viA=; b=z7XMWi34TB4AGpYLy28WVZYiMJ
	2WOWhmWl+B5uGCDA0iSP+rxeQgNIW/PPPKGzuQyfo8fp9z3BeC5AEwuFTUh81tWi8Qbaqh6NBSuWv
	q0IJbjSY+kA6B3IJUl0vsi/AGixyfzuZ0GQ9mQklsMFfcpdF/YgQ9TCP/4uWxA0/9XO/bF9p2Z78i
	md8HAW/dzcIqbO0eUgayAokoBg83R+3jKT7uzS+yIN8orEwMytrnrmKxgRZxMw829CqgvMDuLmZyd
	cqc+cwvoNxOXlHh/CjKGvnI7iyPq/8Y7iKpCx7a4QSBb/T1UMEVk++Iu6aCrSINGeu7zwAkyEAG2H
	MYTg826w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYdX0-0000000ALiC-2Dtx;
	Wed, 02 Dec 2026 06:09:30 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYdWx-0000000ALf4-2IMA
	for ath10k@lists.infradead.org;
	Wed, 02 Dec 2026 06:09:29 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B22u4pY327169
	for <ath10k@lists.infradead.org>; Wed, 2 Dec 2026 06:09:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=xXz8LqeLynaGRcew6n40Vo
	nK9nBH6dIOUr7TkwS1viA=; b=i+kfPABYyj2hNldb2x4EQNfaurZsYN61uNSfZZ
	bSaNHb+MUXrItHvwHDN4hObyQhfiO2e4QBX+/mvDb51szFAiCPZrdkzNx/4hzJyt
	Z57hU4EujBdetjxY8zdIjFzIMk9wKNcH6PL5hr8bJgQFQt3LRIyJuq1eJ+zCHng4
	vobaepBvY2FfqcwrUPL2C+w9WykZK6OLOYaQIEr/cWDukif8/1MUDFGC0Bm700EK
	KDlO+71gfIt1A5QdizfCgV/5WP0bst3qRI1xAQ8z0GmUWiYrtAt8Hf22D//9v6P1
	sBImk4KXi+3SBfYGJOnKajaf7LdbCbNLQEUAxpJStQ+3CkXA==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4kya2kx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath10k@lists.infradead.org>; Wed, 02 Dec 2026 06:09:25 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-375bac6bd21so12081105eec.0
        for <ath10k@lists.infradead.org>; Tue, 01 Dec 2026 22:09:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796191764; x=1796796564; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=xXz8LqeLynaGRcew6n40VonK9nBH6dIOUr7TkwS1viA=;
        b=Ve/FVyMuWqFjkzdAGFlEoyEGcxdy212S/5SCbPu2Qc6oAkpbGxDa0nUeth2Fqfxnbv
         sIL9Qzm+P1f/+BoEmJJgueuA6xQkmo3PLIR6zjl/TzzbraTmzJpHP/LKq3ghPVrxPMNs
         bBg6BEdH/5/oaDYw/nfwYZ1CgCqFdwHaqTEKjzkn1f9x6vjYh9E4Ib/AJVRlA+/KIzvK
         fBUrbVgm6Pn2Q3ZmWxXpLzopHWFURvR6l7I4N8Y0qBJzTagPYpBBMs9Pfk1Y/o27tq4f
         BfIV6G5frLyuecLGD+BJ/np4vpTc5fe2ITRD2pHdSOFRR4nZlIHQp3u7gWr7yuIsl+/M
         5xag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796191764; x=1796796564;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xXz8LqeLynaGRcew6n40VonK9nBH6dIOUr7TkwS1viA=;
        b=FPf+Ok/FtPtSiw+yPEehJdXAPEMNY7Q2LiKSQIIyubEX/P8K/VvdG4vjOMw56sw26k
         C41VF01C0n4WX5Yl6zG0Zb+CQzVzeVnZZPa0aW+wQdRrJBF0AGOTDl4jC509hkTtJrOv
         pppfInHBkCeBiMKU8tllLH6Je7HaBU8yYsxw/POVXqBPVMkhs7D+AAZVgx1Il7T4z9qI
         /Kdy7inQMj6fnOgu80kSeW8WyJN0tzMwNk/M+aSJWkcNk0ow5YLzdegno6hH/Ghj6G+C
         UjajHavxy3rHxTVaC+35PF8JhCFcBGKnBgTrfOyS3le1mgayLoRRQtt7YSEof+zrhDCM
         UdcQ==
X-Forwarded-Encrypted: i=1; AL+hErHz9S1rXP+U1stvGF1ly0eykbhiOwX2skekSUNhofhZQVqOmJ9wAYf1ZnELbP92IIvEQZThxo8=@lists.infradead.org
X-Gm-Message-State: APuU4Z8FI4Vp8Ptm/aMjDggkZxaJxC2LVbITTo+qV8QIPn6KYMfzmqYa
	+stnPy1yFALvtnBhNrHnNXKFsk2tIpqalTdRNHSbSEmlbRj7j87YiA9TcOWWNzvBcdMjQKGuX91
	GkFkElh+/S2OymH8dzTjorO8Tn3XCwpeqSOBiYISVdd4rptQ6vVQQSd+VmrZ3jyvzKx3f7OtOz8
	U=
X-Gm-Gg: AZFdTZdP6B1L+1soYbTmMvhnxpzkPOzq4A0hbnyXDyy0TRhVFIIFqkihbyJsaAlBO1f
	oedpgWuC5pXorobM1y9tBfEAgG1Np+dqESP5z70Rgbff0SCYQNcFQ01Cd69UGV933a2kgX/fMDo
	1w3gXoha/iKoYU6R3O6nZNPFBmD6UaSoUg2nD6hWa6J8VA2pFgnCg0zvw3JbsLiVUw9yQof/5Bb
	Y3YfpUSjNB8sqUcvL/Rc/5sLO2n5uWQHHK82HGHQxJTNzvwAF7KBKeETA9rDjqZFy/KO49m16dP
	79GtFbGuY4rbxFqICZRxpUUS30Ay2HrwTAQv7J87UDEVauJ3TI/u4jw97RNg+joTpeyAX4ndsqO
	j19A9sZEnFqS0aJa4MsvJ6DitbOSX7fq0yfG6ij1FR6K0R/AgP387HR+unCrTDXXY3wMawG20cw
	NK3Nik+mWyUXNndt1ytOhpO73J
X-Received: by 2002:a05:693c:2181:b0:385:5ea7:73f with SMTP id 5a478bee46e88-3856f94ed95mr40726664eec.7.1796191764190;
        Tue, 01 Dec 2026 22:09:24 -0800 (PST)
X-Received: by 2002:a05:693c:2181:b0:385:5ea7:73f with SMTP id 5a478bee46e88-3856f94ed95mr40726648eec.7.1796191763666;
        Tue, 01 Dec 2026 22:09:23 -0800 (PST)
Received: from hu-kangyang-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm145065345eec.11.2026.12.01.22.09.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 22:09:23 -0800 (PST)
From: Kang Yang <kang.yang@oss.qualcomm.com>
Subject: [PATCH ath-next v5 00/12] wifi: ath10k: fix recovery and WEDGED
 failure handling
Date: Tue, 01 Dec 2026 22:09:09 -0800
Message-Id: <20261201-recovery-v4-v5-0-f980968eec16@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAW2D2sC/yWMwQ6CMBAFf4Xs2U0oWhL8FeMB21dYDsVsa4Mh/
 LtVj5PJzE4JKkh0bXZSFEmyxgr21JCbxziBxVemru16Y8zACrcW6JvLhT1ssD6YM4ZAtXgqgmy
 /243GPHPElun+N+n1WODyd0bH8QEQG/qqeQAAAA==
X-Change-ID: 20261119-recovery-v4-de5f5df13e9f
To: Jeff Johnson <jjohnson@kernel.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Cc: Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
        linux-wireless@vger.kernel.org, ath10k@lists.infradead.org,
        linux-kernel@vger.kernel.org, Kang Yang <kang.yang@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796191762; l=6015;
 i=kang.yang@oss.qualcomm.com; s=20260921; h=from:subject:message-id;
 bh=EIMP8YeVWp0uzVoX++9D+66ktBhBAo0TstcZmvSA/90=;
 b=xRkrCWTkH+xyYk2fAuPVchq4nYrxTxlexUZi7aQoHbQOr4mew+c1JwNLmNeUUniUbDpDOP6gM
 k6TIcWWP3tPBS+Uhg7YRxw597xbipWh4D5DGak/IRoV2In8P8snjhMB
X-Developer-Key: i=kang.yang@oss.qualcomm.com; a=ed25519;
 pk=qz684ZqyU2kfjPKl3UVYeUcHg1oCLfFIhi0n3vK+MFk=
X-Authority-Analysis: v=2.4 cv=O8ysLx9W c=1 sm=1 tr=0 ts=6b0fb615 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=JfrnYn6hAAAA:8 a=oeaOjukntpuB9agaaR0A:9
 a=QEXdDO2ut3YA:10 a=6Ab_bkdmUrQuMsNx7PHu:22 a=1CNFftbPRP8L7MoqJWF3:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAyNCBTYWx0ZWRfXxQx5/iVSJPJ6
 R5txvjIQhZ+q9mhw2vG7+itL1cFRSNclXOXJASkyAFjE8QlzwMmhpr5zJdVfiaeoi3dLeTB9hsB
 7Tr5rELMFOCyBYP5aWsvbeEqihpJ6W0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAyNCBTYWx0ZWRfX3nNyJzP+u7uf
 R9QZPtRRQeJeceZkB8QYVZ4ltPBmEK3HATfF+p92uXOYYwawg82pqW290+4WG9cap4y0/qdx8Zh
 O50B1gXQ1jY0WS0jEOZBCFADXFKieitNm/WTdZsagaCK2EF5oGzNNviHqb94DfxZdq1KcRNDUgS
 uYbkw0GmVeY4Nf1lZ1CWuNhDaKeSVPLgWW0XYjX0Zo+1/CSCqvvXdMJY37g3O91tNrOfRUTnEtN
 UhJIryzpiJVMfCEWbERusUQX5ow3Dul5vQJD+6Oi0cYHmQPiY1yM8X3dTM6BVUPHvkMQH0t0iTm
 xREizMSkG+rSP7ZdCOpdfAFFehE2mK21efugsT0Kv6A875LSgf1OxjENXoRIq39oZF1Ju2UG+gp
 yX6enQi6Q0Dundq9S1YdTauUq36nwWyP/FXwkQYtP2IdZZ17hrQPCZsKkIF724UJu4/el2VVeAv
 zsGKyZ3tZvZMtWpSxdg==
X-Proofpoint-ORIG-GUID: UVU14f0jfrA4_4l40c1ZDiRqpOpsHQDF
X-Proofpoint-GUID: UVU14f0jfrA4_4l40c1ZDiRqpOpsHQDF
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_01,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 adultscore=0 spamscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020024
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_220927_620264_88D60DF6 
X-CRM114-Status: GOOD (  19.93  )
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

Recovery failures can consume significant time before the
driver eventually gives up and enters ATH10K_STATE_WEDGED.

This series fixes several issues in the recovery and WEDGED
failure-handling paths, including recovery detection,
recovery time bounding, waiter release, and PCIe error
handling.

Several patches fix specific bugs and therefore carry Fixes
tags. The remaining patches address closely related issues in
the same recovery path because the fixes alone do not fully
resolve the reported failures.

Taken together, the series ensures that recovery either
succeeds or transitions to ATH10K_STATE_WEDGED within a
bounded amount of time, avoids unnecessary waits after
recovery has failed, and reduces the likelihood of watchdog
timeouts on affected platforms.

Google has reported this class of failures for an extended
period, with more than 4000 observed crashes over the last
month.

---
v5:
- patch 2: in ath10k_reconfig_complete(), move
  cancel_delayed_work_sync() and the pending_recovery reset
  in front of the ATH10K_STATE_RESTARTED check so the monitor
  cancellation always pairs with the reset and the final state
  is read after the monitor can no longer run.
- patch 5: introduce ath10k_peer_delete_start() that wraps
  reinit_completion(&ar->peer_delete_done) and
  ath10k_wmi_peer_delete(), and use it from all three
  peer-delete call sites so the reinit-before-send pattern
  lives in one place.
- patch 9: trim the verbose comment next to
  ath10k_sdio_disable_intrs() down to "Prevent IRQ storm.".
- patch 11 (new): move irqs_disabled_comp into struct
  ath10k_sdio so a late complete() from wr_async_work or
  ath10k_sdio_drop_wr_async_reqs() cannot write to a dead
  stack frame after wait_for_completion_timeout() has
  expired.
- reformat the series' multi-line block comments to the
  "/*" alone on the first line kernel style.

v4:
- patch 1: also clear pending_recovery and cancel the monitor when
  ath10k_core_restart() has nothing to restart (OFF state), and arm
  the monitor before queueing restart_work.
- patch 2 (new): the monitor never restarts restart_work, so its
  periodic re-arming and fail_cont_count only measured elapsed time.
  Replace them with a single one-shot deadline and drop fail_cont_count
  and ATH10K_RECOVERY_MAX_FAIL_COUNT. The time allowed for recovery
  stays at 20 seconds.
- patch 3 (new): shorten the recovery timeout from 20 to 10 seconds.
  This replaces the old patch 4 ("bound recovery time before entering
  WEDGED") and its recovery_start_jiffies based 15-second deadline,
  which a single timeout makes unnecessary.
- patch 4, 7: adapt to the one-shot monitor, no functional change.
- patch 9: reword the commit message to match the order of the
  calls.
- patch 10: fix the function name in the commit message.
- patch 11: describe the change in skb ownership in
  ath10k_sdio_hif_stop() in the commit message.

v3:
- rebase onto the latest ath-next.
- patch 1: fold the old patch 5 ("check the recovery deadline on its own
  timeline") into this patch, so the recovery monitor is a self-rearming
  delayed work from the start; move recovery_start_jiffies to patch 4.
- patch 4: reword the commit message; recovery_start_jiffies is now
  introduced here, where it is first used.
- patch 8 (new): on SDIO, mask the target interrupts and start recovery
  when an invalid HTC bundle count is read from the lookahead, to stop
  the SDIO IRQ storm.
- patch 9 (new): reject scan requests while the device is not running.
- patch 10 (new): sdio: drop pending async writes and stop the sleep timer
  and work across power cycles, so stale requests cannot touch the bus
  after power up.

v2:
- patch 3: also wake wow.wakeup_completed, peer_stats_info_complete and
  wmi.radar_confirm on WEDGED; reinit peer_delete_done before each
  peer delete command.
- patch 5: remove the early-return time_after() branch from the monitor;
  in ath10k_reconfig_complete(), cancel the monitor with
  cancel_delayed_work_sync() before clearing fail_cont_count and
  pending_recovery.
- add SDIO Test-on tag.

To: Jeff Johnson <jjohnson@kernel.org>
To: Loic Poulain <loic.poulain@oss.qualcomm.com>
To: Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Cc: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
Cc: linux-wireless@vger.kernel.org
Cc: ath10k@lists.infradead.org
Cc: linux-kernel@vger.kernel.org
Signed-off-by: Kang Yang <kang.yang@oss.qualcomm.com>

---
Kang Yang (12):
      wifi: ath10k: fix SDIO aux workqueue starvation in recovery detection
      wifi: ath10k: replace the recovery failure count with a single deadline
      wifi: ath10k: shorten the recovery timeout to 10 seconds
      wifi: ath10k: wake blocked waiters when entering WEDGED state
      wifi: ath10k: also wake remaining blocked waiters
      wifi: ath10k: hard-block the radio when entering WEDGED state
      wifi: ath10k: remove now-unused driver_recovery completion
      wifi: ath10k: trigger recovery on PCIe MMIO wake-up failures
      wifi: ath10k: trigger recovery on corrupted HTC bundle lookahead
      wifi: ath10k: reject scan requests while the device is not running
      wifi: ath10k: move sdio irqs_disabled completion off the stack
      wifi: ath10k: drop async writes and sleep timer across power cycles

 drivers/net/wireless/ath/ath10k/core.c | 111 ++++++++++++++++++---------------
 drivers/net/wireless/ath/ath10k/core.h |   9 +--
 drivers/net/wireless/ath/ath10k/mac.c  |  37 +++++++----
 drivers/net/wireless/ath/ath10k/pci.c  |  24 +++++++
 drivers/net/wireless/ath/ath10k/sdio.c |  85 +++++++++++++++++--------
 drivers/net/wireless/ath/ath10k/sdio.h |   1 +
 drivers/net/wireless/ath/ath10k/snoc.c |   8 +--
 7 files changed, 178 insertions(+), 97 deletions(-)
---
base-commit: 1983b40acfcb3c3464b291c85977290a785bcfdc
change-id: 20261119-recovery-v4-de5f5df13e9f

Best regards,
--  
Kang Yang <kang.yang@oss.qualcomm.com>


