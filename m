Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8541F606A31F
	for <ath10k@archiver.kernel.org>; Mon,  7 Dec 2026 08:10:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=w2CczwAN;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GyxyhwaN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HhYW2JLC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=zQ9ylq99eNsipPkhKcr9b6F62OnKmrGEwqQP8eIBtUI=; b=w2CczwANGDJ8qZ
	W/mFgi0wV+AWnVamXpTQV9U51xZ/P/RK9rvvP3lIhwUdksNJJMASF+AiRUf9Er6FARP4rli0daNdQ
	YG2y2a9eIZsNq41eN3xq7IGgbynpIXCfzlqQ+DM2hS3WwSraadhdqBWk3EwB4QU90nuosUhba3wL7
	WFbhTmcVwkL2pIxdcLHHd/FkgLoF7UujqN7riAPEcAzFsx/cgd87vQ/jPjlqEtYrfQAe2EVP0H6Bb
	wOA3BXJMINSUSjEde7npO5pieXwU7bMrmlr+B0zHDogqM5m+Q/SY3qA+WX4jhw/aErkSpa1+kfVKD
	55dIeTw3VAAXW++TJt7Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaTo6-00000004sXk-1mWk;
	Mon, 07 Dec 2026 08:10:46 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaTo4-00000004sXO-1GzS
	for ath10k@lists.infradead.org;
	Mon, 07 Dec 2026 08:10:45 +0000
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76jwKF2933055
	for <ath10k@lists.infradead.org>; Mon, 7 Dec 2026 08:10:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	zQ9ylq99eNsipPkhKcr9b6F62OnKmrGEwqQP8eIBtUI=; b=GyxyhwaN0ymCZwsf
	OmfWfdctG/rHrYqaE1jWic29DiNR5vjvIHDhIMhMOEU+0rjOl8UIeKUN9M1x5uOr
	WAV014Jh2v8mgix+3KqJy01WyvelLmjCcwDazo1bOi8jdPaq0+WERmXaQfPA9aFk
	dWfgytIFkLV2pxWVbHjpaVpoHNwWEr+ZWUzDF1Gl4mwlN1B8rZBUFMhb5vyTr3eO
	ksIU0Ahj2boydptgTzVEzNGGuoj39CqLCqguGdqLFpBghFuQIuC723pAgs3hVvBF
	LTkc63sYCaAgUoZdl+588H1s9STFNkj0fwkb5sX8MvLxRxLOLCQovFy7YkAmfk/j
	/2x8jA==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbpc6hbg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath10k@lists.infradead.org>; Mon, 07 Dec 2026 08:10:43 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b41e8c1ac0so4891694a91.2
        for <ath10k@lists.infradead.org>; Mon, 07 Dec 2026 00:10:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796631042; x=1797235842; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zQ9ylq99eNsipPkhKcr9b6F62OnKmrGEwqQP8eIBtUI=;
        b=HhYW2JLCBpSpfBJL8Zv9EMFNPzmwu7hj8OjLLZoEW2NFUfY/XUTjjYrRwrocHJBViQ
         JJ/1ImJNiNkyRah33kSLskFdg3Uz8jn1/gib2p5PbimV7BYXOKwJ8J6IntkPP/qeNc9c
         sYNzGlSTxaq2jxK1zHaROOD4zFEQNBbfZD00GHEdTOY0oC9GPVl75Ot+sjLz8iMe66Hv
         UwaMG6hB9IsJ14Ggu7tG939u/JdfY941LpYlK3auPfBI2m8AJIMLMqHvjEbREepK5ZNP
         hFdMptPlH2FZRHWCOLgeVi3M/hJqaor/xqfThmvJQtxAkodGdHgI8wiGyuLrakBVzazT
         992w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796631042; x=1797235842;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zQ9ylq99eNsipPkhKcr9b6F62OnKmrGEwqQP8eIBtUI=;
        b=w0ddVbtiBYy+Mplm/XXxLh0sevnzPbdZd3AwSpUE1T6HuquNvPLC3rnfu41TtJUBUr
         /2Aewc989XVX+LeNzNgvPoVT1NFWRYoHznqdLr8Wkp6rFnOHm1SSWoxmmx9PBG0gmIBU
         jmvPk0Vl9ROZqABngFZs9QvDRcZifMfbv05mVFVvRDWaRAsUz6iteQA9a0IGQTyH5+xx
         oDdM830kU7YeofjtBPd8LzDvbYcu8nSACf91Lc8UHZc0zGfsrd7eQs4+lPo8RjWaDP6K
         N0lhXygXHUN/7AhYsUnTEqc13Q6ThTeWKdEjQ+K2rxkmCdzlh4KCeywFhlZ1GYa+KNnN
         GGJw==
X-Forwarded-Encrypted: i=1; AL+hErHXToUT6o+s6x7wYl93dmM7d4N5orS/QxOjFyjK7XM5DdmOH8C7mTlKbUPyIn/HRx9eYWzybgQ=@lists.infradead.org
X-Gm-Message-State: AB4q+uHdrMINOJy2ak8ojrVTbEfeRfPfmbgGbCxLEFY1hN+I1Pb0qMQu
	OxX24WUqffkSF9P7UPEE+WiqoszsjuuneLxDvyYkBh8StGLZBmDoH4/o+7Q3+RUxCRU+Id43Xi/
	0WYR3CemfDAkm2tVdVFe7221gBJb81c95haXlF8EJQcmxGndvZkpZdQB/cMh6fNw4
X-Gm-Gg: AZFdTZd4oJNxKXbULvWfTxPXlp2zMutdfWQT5ufrPar/GUVaUxZDJQFxE4pStpl7CW7
	Mdtkmt2bfH7NoKSyZ/JJJJRl3BPPzTpnnnGAtI6H847jTTtG98jrBytuS3zPJ7Ou7NQRTxau+IK
	h/h+w205rv7c/qZ/8cvqgpJLlWleY91xUS+cNNP7pQaMbLWjrjENkOmyuVawYuO98wYqHJD07X5
	heWPtcqDrCESkHEp/8rW09b9ehv+pnku2vuZr5Fa6FW4dYWx8TCiBG41ZUStc0g2oSXs1D5UTgX
	xUZQcIRrEPAkyRfUL8QhAY3Co8uGcwBqf/FOsASYuH1BSw8JRfr21pKu+fqSECsnCCArsJUylTF
	jSpFKvz61UljDWIvs4pGqO4HVMgNYFdzFkfEFMENptpgr/sbUSWQo4naztTOn+voOcuy+VX3XTa
	zZIkR+uUa/l4+hS5BwP1GOgnk4bOBm0kwIzz56zK+LPkY=
X-Received: by 2002:a17:90b:4a48:b0:3ac:4291:f569 with SMTP id 98e67ed59e1d1-3b5e053b0bcmr9083539a91.8.1796631041774;
        Mon, 07 Dec 2026 00:10:41 -0800 (PST)
X-Received: by 2002:a17:90b:4a48:b0:3ac:4291:f569 with SMTP id 98e67ed59e1d1-3b5e053b0bcmr9083524a91.8.1796631041247;
        Mon, 07 Dec 2026 00:10:41 -0800 (PST)
Received: from [10.133.33.7] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc54888sm15568061a91.11.2026.12.07.00.10.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 00:10:40 -0800 (PST)
Message-ID: <dbbdb945-0e64-45ae-9327-9d19d2a80076@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 16:10:36 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH ath-next v5 00/12] wifi: ath10k: fix recovery and WEDGED
 failure handling
To: Kang Yang <kang.yang@oss.qualcomm.com>,
        Jeff Johnson
 <jjohnson@kernel.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>
Cc: Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
        linux-wireless@vger.kernel.org, ath10k@lists.infradead.org,
        linux-kernel@vger.kernel.org
References: <20261201-recovery-v4-v5-0-f980968eec16@oss.qualcomm.com>
From: Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261201-recovery-v4-v5-0-f980968eec16@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyMiBTYWx0ZWRfX4orLXvm/5w27
 JtV9PX7vUZEwPZrFoyXC+fZ7pjQ/su/5lJIjHh1UCdLiR3zBEh773QOi0SxnmtjsNAVmp+08sT/
 LdsFfqo1mW/LcNyItSQXZVXVaoMPqwY=
X-Proofpoint-ORIG-GUID: B0o47-SWAN18TNSHIF5roGu9hmrK9i5E
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyMiBTYWx0ZWRfX1sLvRrOpTvdO
 ksz3c80VsWbWqv6X6/LGlTotKG4S1qViSDPzWBY1UKz4DNvPPUtEQc89Uk9GRFrtSbpDjFev0xV
 sStvdoaIpcCYwu4hbgjetxz4uIhYw3/odhyHEz31ZDYiqMBgWVNAdCUYEz4+O4uiYr6CgbZDQAW
 2R1+AVLVDKJQBkoXCA8SyRSqPugO1Sg1H2juVJ/Z7+owkVKjEDwlTP5rP4frV7eC/5NyEja0Jy4
 oXbuAMZW28RRkY8MbTgch4dSmfHcSg/FzNN83cJaYUF0xXxVB4a19GaBBQwvTJN9v6RSErpdbgt
 melNmklSDBt+2rzzyhcUhjdFoPF3lp4q7p3fbWQixy4zkZz/ki/2s2oXWWHAh/tlZlFcv69s4P/
 L07EXB9qSBKia5I3Pb3m1VvmYVKu3z4HU5U/YQyrhD4qp7KUfewWqS3n6QN7uCdaOM330fCMyOC
 OQ0M/I0x12v/hDmezTw==
X-Proofpoint-GUID: B0o47-SWAN18TNSHIF5roGu9hmrK9i5E
X-Authority-Analysis: v=2.4 cv=BI8mP1QG c=1 sm=1 tr=0 ts=6b166a03 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=JfrnYn6hAAAA:8 a=KmDZYeaBWni3bfZtPJ4A:9
 a=QEXdDO2ut3YA:10 a=uKXjsCUrEbL0IQVhDsJ9:22 a=1CNFftbPRP8L7MoqJWF3:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 phishscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 bulkscore=0 adultscore=0 impostorscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070022
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_001044_491140_3A70FF14 
X-CRM114-Status: GOOD (  33.29  )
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/2/2026 2:09 PM, Kang Yang wrote:
> Recovery failures can consume significant time before the
> driver eventually gives up and enters ATH10K_STATE_WEDGED.
> 
> This series fixes several issues in the recovery and WEDGED
> failure-handling paths, including recovery detection,
> recovery time bounding, waiter release, and PCIe error
> handling.
> 
> Several patches fix specific bugs and therefore carry Fixes
> tags. The remaining patches address closely related issues in
> the same recovery path because the fixes alone do not fully
> resolve the reported failures.
> 
> Taken together, the series ensures that recovery either
> succeeds or transitions to ATH10K_STATE_WEDGED within a
> bounded amount of time, avoids unnecessary waits after
> recovery has failed, and reduces the likelihood of watchdog
> timeouts on affected platforms.
> 
> Google has reported this class of failures for an extended
> period, with more than 4000 observed crashes over the last
> month.
> 
> ---
> v5:
> - patch 2: in ath10k_reconfig_complete(), move
>   cancel_delayed_work_sync() and the pending_recovery reset
>   in front of the ATH10K_STATE_RESTARTED check so the monitor
>   cancellation always pairs with the reset and the final state
>   is read after the monitor can no longer run.
> - patch 5: introduce ath10k_peer_delete_start() that wraps
>   reinit_completion(&ar->peer_delete_done) and
>   ath10k_wmi_peer_delete(), and use it from all three
>   peer-delete call sites so the reinit-before-send pattern
>   lives in one place.
> - patch 9: trim the verbose comment next to
>   ath10k_sdio_disable_intrs() down to "Prevent IRQ storm.".
> - patch 11 (new): move irqs_disabled_comp into struct
>   ath10k_sdio so a late complete() from wr_async_work or
>   ath10k_sdio_drop_wr_async_reqs() cannot write to a dead
>   stack frame after wait_for_completion_timeout() has
>   expired.
> - reformat the series' multi-line block comments to the
>   "/*" alone on the first line kernel style.
> 
> v4:
> - patch 1: also clear pending_recovery and cancel the monitor when
>   ath10k_core_restart() has nothing to restart (OFF state), and arm
>   the monitor before queueing restart_work.
> - patch 2 (new): the monitor never restarts restart_work, so its
>   periodic re-arming and fail_cont_count only measured elapsed time.
>   Replace them with a single one-shot deadline and drop fail_cont_count
>   and ATH10K_RECOVERY_MAX_FAIL_COUNT. The time allowed for recovery
>   stays at 20 seconds.
> - patch 3 (new): shorten the recovery timeout from 20 to 10 seconds.
>   This replaces the old patch 4 ("bound recovery time before entering
>   WEDGED") and its recovery_start_jiffies based 15-second deadline,
>   which a single timeout makes unnecessary.
> - patch 4, 7: adapt to the one-shot monitor, no functional change.
> - patch 9: reword the commit message to match the order of the
>   calls.
> - patch 10: fix the function name in the commit message.
> - patch 11: describe the change in skb ownership in
>   ath10k_sdio_hif_stop() in the commit message.
> 
> v3:
> - rebase onto the latest ath-next.
> - patch 1: fold the old patch 5 ("check the recovery deadline on its own
>   timeline") into this patch, so the recovery monitor is a self-rearming
>   delayed work from the start; move recovery_start_jiffies to patch 4.
> - patch 4: reword the commit message; recovery_start_jiffies is now
>   introduced here, where it is first used.
> - patch 8 (new): on SDIO, mask the target interrupts and start recovery
>   when an invalid HTC bundle count is read from the lookahead, to stop
>   the SDIO IRQ storm.
> - patch 9 (new): reject scan requests while the device is not running.
> - patch 10 (new): sdio: drop pending async writes and stop the sleep timer
>   and work across power cycles, so stale requests cannot touch the bus
>   after power up.
> 
> v2:
> - patch 3: also wake wow.wakeup_completed, peer_stats_info_complete and
>   wmi.radar_confirm on WEDGED; reinit peer_delete_done before each
>   peer delete command.
> - patch 5: remove the early-return time_after() branch from the monitor;
>   in ath10k_reconfig_complete(), cancel the monitor with
>   cancel_delayed_work_sync() before clearing fail_cont_count and
>   pending_recovery.
> - add SDIO Test-on tag.
> 
> To: Jeff Johnson <jjohnson@kernel.org>
> To: Loic Poulain <loic.poulain@oss.qualcomm.com>
> To: Baochen Qiang <baochen.qiang@oss.qualcomm.com>
> Cc: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
> Cc: linux-wireless@vger.kernel.org
> Cc: ath10k@lists.infradead.org
> Cc: linux-kernel@vger.kernel.org
> Signed-off-by: Kang Yang <kang.yang@oss.qualcomm.com>
> 
> ---
> Kang Yang (12):
>       wifi: ath10k: fix SDIO aux workqueue starvation in recovery detection
>       wifi: ath10k: replace the recovery failure count with a single deadline
>       wifi: ath10k: shorten the recovery timeout to 10 seconds
>       wifi: ath10k: wake blocked waiters when entering WEDGED state
>       wifi: ath10k: also wake remaining blocked waiters
>       wifi: ath10k: hard-block the radio when entering WEDGED state
>       wifi: ath10k: remove now-unused driver_recovery completion
>       wifi: ath10k: trigger recovery on PCIe MMIO wake-up failures
>       wifi: ath10k: trigger recovery on corrupted HTC bundle lookahead
>       wifi: ath10k: reject scan requests while the device is not running
>       wifi: ath10k: move sdio irqs_disabled completion off the stack
>       wifi: ath10k: drop async writes and sleep timer across power cycles
> 
>  drivers/net/wireless/ath/ath10k/core.c | 111 ++++++++++++++++++---------------
>  drivers/net/wireless/ath/ath10k/core.h |   9 +--
>  drivers/net/wireless/ath/ath10k/mac.c  |  37 +++++++----
>  drivers/net/wireless/ath/ath10k/pci.c  |  24 +++++++
>  drivers/net/wireless/ath/ath10k/sdio.c |  85 +++++++++++++++++--------
>  drivers/net/wireless/ath/ath10k/sdio.h |   1 +
>  drivers/net/wireless/ath/ath10k/snoc.c |   8 +--
>  7 files changed, 178 insertions(+), 97 deletions(-)
> ---
> base-commit: 1983b40acfcb3c3464b291c85977290a785bcfdc
> change-id: 20261119-recovery-v4-de5f5df13e9f
> 
> Best regards,
> --  
> Kang Yang <kang.yang@oss.qualcomm.com>
> 

Reviewed-by: Baochen Qiang <baochen.qiang@oss.qualcomm.com>


