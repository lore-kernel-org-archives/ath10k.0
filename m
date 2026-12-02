Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A775D606A32A
	for <ath10k@archiver.kernel.org>; Wed,  2 Dec 2026 06:09:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ozicOVOc;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BbCiIAxJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Fy7XNf8w
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=UFn8Y6ylbdqS/QX+Juajq+ibYTL1GAf0nwRU799z248=; b=ozicOVOcTfglmU
	sKjVbRRJV40Nmio+fWMuVumxvAAJ3nSDqg9O8r91BRn2h8iKknNjKW3hcCZCwQTrV7tUb9cZ7RM+R
	kY1cYz295+U7Jtzb1N/OJovuZxjyXq0SnknJm9tdlopkwLzD4AZ5JwwHIJAcwWVjZK9TqIoTCtfQR
	35+0U5xoBymRjYVwugrCLnfG4ymn+w+onvreQzAHUSRRNMn7Hbi+bcpLE2HYkN6nJWni+UyqSsok4
	Y89up2cCSq4HT1P3eadgghs4VeBHylXDVwmzkYi6JLPsIMLOem0NBAqkx0a5XaxslztUSeKvIqAGp
	eyKSdkCylnAHVD69woDA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYdX1-0000000ALje-3e9Q;
	Wed, 02 Dec 2026 06:09:31 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYdX0-0000000ALhc-0oNB
	for ath10k@lists.infradead.org;
	Wed, 02 Dec 2026 06:09:31 +0000
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B22u4RQ3048626
	for <ath10k@lists.infradead.org>; Wed, 2 Dec 2026 06:09:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	UFn8Y6ylbdqS/QX+Juajq+ibYTL1GAf0nwRU799z248=; b=BbCiIAxJJ1NC9V7N
	A3iGl1uSnCilo4Ys8auhGtssAJW7gcqO4Bi3DW3V67R7Kyi1vsdekfDZLgPwPTJz
	8nUSxUO+pBG3gv33TbbhyQQxhiiB/fvQBE4j4ior6rkxOu5K7J2Mpz6IcE5Qtels
	pkfRirHYp8NSkC2N90tLuXwenc635emjrzp01dztVAsy+atKm+TNx5YzE2bA3LEg
	SiEo1nkUZQ8kvAT6irUbMyP5qg6kQZCsCdxPPHowq6NGvdJZB5soNQl1yyfD/1KF
	5X33keydKNSRjajQJ2b0VplEHp8sikkDWR78oBsh8raBAeHCGRL0UhQswqXWR9jT
	GyCXmA==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja3aj2cyk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath10k@lists.infradead.org>; Wed, 02 Dec 2026 06:09:29 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-386a0f79047so14201206eec.1
        for <ath10k@lists.infradead.org>; Tue, 01 Dec 2026 22:09:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796191769; x=1796796569; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UFn8Y6ylbdqS/QX+Juajq+ibYTL1GAf0nwRU799z248=;
        b=Fy7XNf8wPZbwCFqYAp/9LY6Xf5lQkPHaRZu3YRzvmXEI4qlV2IdnRyC9YIR76prSMn
         F24927dxbycI4CIzIYfhIjcwrBGEnwfxDTHikaMd1QYPGuX6Dgysl6i+v0/YPyTwgIDe
         1bqIskw0vz3raQe383gGAiwt85f0JkVc9fy+G8T/2ZF701JO8Km2C8eXCRIJaDMJ/9Wg
         DLrQeo68D64eWW13aSGVDXv4SQXb+y0zZsXLnfuvTdbY8nRhRF0e+Ep0miFzIsKGZRTy
         MEFztQapDu8kImlmvn7eNwUvNJItW9jGAg+cp8Yv44bCQBuclW3050h8Kl8exa2n622S
         rJUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796191769; x=1796796569;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UFn8Y6ylbdqS/QX+Juajq+ibYTL1GAf0nwRU799z248=;
        b=UPoQ7QdUfgRfUiHsCH2bKKTsiITkhMhrKpx6QCyOc3l8xic31KKrD/w02lYGoKDxmx
         cJHdY/mHkKYmyqpAAY1rr2ZQ3WoIDnhDOZ/WdGuVVRoHIf6GXQqIahq1WfvS/rcLbuTC
         2g0Oco83zb/g/LBpZh/4WFXKLSDhYPJ6lPvGBQBViqdeIIlZlN4rLApPcRWohkqiQWn8
         41o3Xh4Lgi30K/deVVItFbDE6mi3gxOUlqX2FDUPb5Y/jFY8wR3G3Gx5j3WVNhrFEKKF
         DwW5ZbiXOTRyLwSL/SheuJJEJ2dSJBXeTZdW7oL4AJRE0/UQI8PVU5v/4wrQfEskWXVI
         iGLg==
X-Forwarded-Encrypted: i=1; AL+hErGhLbvp9sAtwuyKaupIbnhKAhbLGsFVq1uBjnPf8CWgMDsGmBlpdWf0n+r9BNaxqnF/RSS77tI=@lists.infradead.org
X-Gm-Message-State: APuU4Z8lB8+u6uUkdHtp2beiVs7X+Eatkk7UUByKzOveGzCyoHWeQpUK
	+3dx2NWATJXcrmtCM4xhVZvjfPgA/GcFJ3FNL9LEqjJv1UPWLcFuAbn8V6rvSDtU3R8c066xK6k
	vP/mkKVVdkaov4Qz0i9urs6nvudj4M2rU6BWYbwEpoDsfw5KVudF2CVZ+A9vI5Mbz
X-Gm-Gg: AZFdTZfKvHnhaE8MhwyWfCmlCXil1ctul4+QrCRRc1KZREmFG4HDVbCYVsWvhrEUFQ1
	mpP/Me9NCwMCloDZgN1zLRtD+pMlOwhWrujWEJuNceJfm/MseLRx3zKrhzFV0V8GzB625kOWrSS
	HPtlp9XiDK23zFeMUyYlm8WwKO8oIU9kDcmLmlRe3apeeUk24zHCunI8RqWYTfEKAehbTTA3T12
	QVboAo8twWAxIqVZlx3zlFw99mko1Uo5yB0TK3fxFN8K1JUZNSAEC3WsF2K+NUdzCE6EqhIHECw
	cfwsRfNbz0nz/w/iunL58qsXVvy9y5134YJc3dmUDG+y+oAX+LOyUtIVkdVkZ0UrM8BSQ0F3Y1Z
	SdJ59b/sTRRIsRHNru0g1J9yE3M0xdlXG58qtReM+wakCFAFvj8pKiX+aVpx+9M7isDUvZyd/d5
	OcC/x16Idwt6WMY8rHUYu7Y2wp
X-Received: by 2002:a05:7300:cc9c:b0:386:a217:aade with SMTP id 5a478bee46e88-386a217e7cemr33123526eec.29.1796191768956;
        Tue, 01 Dec 2026 22:09:28 -0800 (PST)
X-Received: by 2002:a05:7300:cc9c:b0:386:a217:aade with SMTP id 5a478bee46e88-386a217e7cemr33123498eec.29.1796191768216;
        Tue, 01 Dec 2026 22:09:28 -0800 (PST)
Received: from hu-kangyang-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm145065345eec.11.2026.12.01.22.09.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 22:09:27 -0800 (PST)
From: Kang Yang <kang.yang@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 22:09:13 -0800
Subject: [PATCH ath-next v5 04/12] wifi: ath10k: wake blocked waiters when
 entering WEDGED state
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-recovery-v4-v5-4-f980968eec16@oss.qualcomm.com>
References: <20261201-recovery-v4-v5-0-f980968eec16@oss.qualcomm.com>
In-Reply-To: <20261201-recovery-v4-v5-0-f980968eec16@oss.qualcomm.com>
To: Jeff Johnson <jjohnson@kernel.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Cc: Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
        linux-wireless@vger.kernel.org, ath10k@lists.infradead.org,
        linux-kernel@vger.kernel.org, Kang Yang <kang.yang@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796191762; l=4095;
 i=kang.yang@oss.qualcomm.com; s=20260921; h=from:subject:message-id;
 bh=AP+YxEaqhAd+NVDmpTVSzerGv4dD3VdqTf/keQwcs/0=;
 b=/bnScMnsEZjyCn8x1qq63Gt00N2N1HEgFpeUde+DDpKqAHFbR1cbLycdP92yqHsCBM/Guwgj9
 9Yt2x8NdLxvBy+prBCJUQaQZuYg6BCIdCIql2qvUCTXRYzimhur4RWq
X-Developer-Key: i=kang.yang@oss.qualcomm.com; a=ed25519;
 pk=qz684ZqyU2kfjPKl3UVYeUcHg1oCLfFIhi0n3vK+MFk=
X-Authority-Analysis: v=2.4 cv=Y7xtIReN c=1 sm=1 tr=0 ts=6b0fb619 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=6QK6Bl5UZFK8huMW9Y4A:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-GUID: LrAouGpJvwvoWy2-sWTUPY_5pejNyf2d
X-Proofpoint-ORIG-GUID: LrAouGpJvwvoWy2-sWTUPY_5pejNyf2d
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAyNCBTYWx0ZWRfXwbqCmyyZdqhZ
 KsFAog87luIisR1ZvbRjar0ysGIvqOeRNFSj3iRoR0kUXnciZG6wMM6e+ev/uZXlHEsLqvkYYfv
 LyMfMI/rTbKE2wkR+9njazB5pUSAsAk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAyNCBTYWx0ZWRfX9jel3A+7oFhi
 DaILu9g8fYUzJoPqOIWcpRXtI9G2bzUXI6cYFKPW7drPlKoRZBqryauJNd/l9iVgKBedtAUM42B
 jai0b2EkUCAFpoBvRLF07AoPT/hcPqXSEI2SP2L7dMzjrHmnG8Tn9+ftIredkC+8Mb6LH7u8uxo
 akUbpXbi9aIyz1VKt2f0XT6tDB/KqW9bQyu5X4OCu8elLKOmUH0U6VK5+UuD9GOtPVKffV9pkHb
 Wh56j1RKmaVr+KNK62MgobssA64sSZ9NDmnkDf0jzgRPF2sm7PzNEoGU+bI9GsjgQ3lQ6VKh49Z
 H7QXBNlmIUFr84duefbkmWozUl7vEwdLakAo8v+4KlMk2ROoOq1xVQNisIODobsYdNPpPMQtP99
 j0zhv731cuzj/67edhc4dygZzWOpeqCxgnvNbtH6GlwJmyRHhMgAJfhSm54rOYHhyyo4J+G86ux
 frjzyqOckjMURBWfFlA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_01,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 suspectscore=0 malwarescore=0 clxscore=1015 spamscore=0
 phishscore=0 priorityscore=1501 impostorscore=0 adultscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020024
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_220930_250687_16C80809 
X-CRM114-Status: GOOD (  14.78  )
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

Commit c256a94d1b1b ("wifi: ath10k: shutdown driver when
hardware is unreliable") added a fail-count based transition
to ATH10K_STATE_WEDGED after repeated recovery failures.

When recovery starts, ath10k_core_restart() sets
ATH10K_FLAG_CRASH_FLUSH and wakes waiters already blocked at
the time the failure is detected. However, additional waits
may be created later while the recovery attempt is still in
progress.

If recovery ultimately fails and the device transitions to
ATH10K_STATE_WEDGED, those later waiters continue sleeping
until their individual timeouts expire even though no further
progress is possible.

On suspend/resume, these extra wait timeouts consume watchdog
budget. Crash logs show cases where one or two such timeouts
are enough to cause the suspend watchdog to fire before the
driver finishes shutting down.

Apply the same CRASH_FLUSH, queue-stop and waiter wakeup
handling when entering ATH10K_STATE_WEDGED so blocked callers
fail immediately once the driver gives up.

Tested-on: QCA6174 hw3.2 PCI WLAN.RM.4.4.1-00288-QCARMSWPZ-1
Tested-on: QCA6174 hw3.2 SDIO WLAN.RMH.4.4.1-00189

Fixes: c256a94d1b1b ("wifi: ath10k: shutdown driver when hardware is unreliable")
Signed-off-by: Kang Yang <kang.yang@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath10k/core.c | 43 +++++++++++++++++++++++-----------
 1 file changed, 29 insertions(+), 14 deletions(-)

diff --git a/drivers/net/wireless/ath/ath10k/core.c b/drivers/net/wireless/ath/ath10k/core.c
index b617066df652..e907ca1aed3e 100644
--- a/drivers/net/wireless/ath/ath10k/core.c
+++ b/drivers/net/wireless/ath/ath10k/core.c
@@ -2533,6 +2533,32 @@ static int ath10k_init_hw_params(struct ath10k *ar)
 	return 0;
 }
 
+static void ath10k_core_wake_all_waiters(struct ath10k *ar)
+{
+	complete(&ar->scan.started);
+	complete(&ar->scan.completed);
+	complete(&ar->scan.on_channel);
+	complete(&ar->offchan_tx_completed);
+	complete(&ar->install_key_done);
+	complete(&ar->vdev_setup_done);
+	complete(&ar->vdev_delete_done);
+	complete(&ar->thermal.wmi_sync);
+	complete(&ar->bss_survey_done);
+	wake_up(&ar->htt.empty_tx_wq);
+	wake_up(&ar->wmi.tx_credits_wq);
+	wake_up(&ar->peer_mapping_wq);
+}
+
+static void ath10k_core_enter_wedged(struct ath10k *ar)
+{
+	ar->state = ATH10K_STATE_WEDGED;
+
+	set_bit(ATH10K_FLAG_CRASH_FLUSH, &ar->dev_flags);
+
+	ieee80211_stop_queues(ar->hw);
+	ath10k_core_wake_all_waiters(ar);
+}
+
 static void ath10k_core_recovery_check_work(struct work_struct *work)
 {
 	struct ath10k *ar = container_of(work, struct ath10k,
@@ -2547,7 +2573,7 @@ static void ath10k_core_recovery_check_work(struct work_struct *work)
 
 	ath10k_err(ar, "recovery did not complete in %u ms, will shutdown driver!\n",
 		   jiffies_to_msecs(ATH10K_RECOVERY_TIMEOUT_HZ));
-	ar->state = ATH10K_STATE_WEDGED;
+	ath10k_core_enter_wedged(ar);
 }
 
 void ath10k_core_start_recovery(struct ath10k *ar)
@@ -2608,18 +2634,7 @@ static void ath10k_core_restart(struct work_struct *work)
 
 	ieee80211_stop_queues(ar->hw);
 	ath10k_drain_tx(ar);
-	complete(&ar->scan.started);
-	complete(&ar->scan.completed);
-	complete(&ar->scan.on_channel);
-	complete(&ar->offchan_tx_completed);
-	complete(&ar->install_key_done);
-	complete(&ar->vdev_setup_done);
-	complete(&ar->vdev_delete_done);
-	complete(&ar->thermal.wmi_sync);
-	complete(&ar->bss_survey_done);
-	wake_up(&ar->htt.empty_tx_wq);
-	wake_up(&ar->wmi.tx_credits_wq);
-	wake_up(&ar->peer_mapping_wq);
+	ath10k_core_wake_all_waiters(ar);
 
 	/* TODO: We can have one instance of cancelling coverage_class_work by
 	 * moving it to ath10k_halt(), so that both stop() and restart() would
@@ -2650,7 +2665,7 @@ static void ath10k_core_restart(struct work_struct *work)
 		/* hw restart might be requested from multiple places */
 		break;
 	case ATH10K_STATE_RESTARTED:
-		ar->state = ATH10K_STATE_WEDGED;
+		ath10k_core_enter_wedged(ar);
 		fallthrough;
 	case ATH10K_STATE_WEDGED:
 		ath10k_warn(ar, "device is wedged, will not restart\n");

-- 
2.34.1


