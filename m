Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D176606A323
	for <ath10k@archiver.kernel.org>; Wed,  2 Dec 2026 09:55:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=g1Xeb7ZH;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GjOHveFT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VIBzm2AN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=HxhmJbf1QbF2AqNkZFyAtYBbWOBoJ977XsurPJXIli8=; b=g1Xeb7ZH6qyDe6
	8AchZ2hdQtrzXB9lx/QU2VB5BYFFFeGMR0D0sREy43RTSpu6ul13Z5KeFGMFArHlYXnsr88h1SLvu
	YqS3eH+5Pj23zwJzt+UDUP3Sz+SkMPMMtFABt+9+BXeT/4/fClXNpGzOCURwSdgTJytF9iA4xtGnD
	PnMV1cDfKqvULGIAhj5yLMss+BI8mBJ00O0rVLSiAz9MLVjxgLkHGlAO0lQdy6swGGK95TfR8S53g
	3JPOFBCSNVNtpooMp7w8Uu4sCj835qFbYVOKxZAYwEUClyf0T5UkZdulk2dfp8jKc0jfO8tG1nfOW
	VM9YEXU2cesJ7ovmYx9A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYh3Y-0000000AvLv-3tKR;
	Wed, 02 Dec 2026 09:55:20 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYh3W-0000000AvKF-1ZXm
	for ath10k@lists.infradead.org;
	Wed, 02 Dec 2026 09:55:19 +0000
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26pGIT3829954
	for <ath10k@lists.infradead.org>; Wed, 2 Dec 2026 09:55:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	HxhmJbf1QbF2AqNkZFyAtYBbWOBoJ977XsurPJXIli8=; b=GjOHveFTZGNd8YL4
	wRR1mAkT4rjTa4xMDPBfKSMgcg63ootrpDpEhLOwsPIxUd6UJppFLwB91oktcZ7z
	/P1s293c78MMV2SyWuu7TSymYFQp39yjMSAM766xJ43AYd1w6q+Os9COw1l2P3vW
	LuKvXmOM74CfK2r9CeAUguGf/PC1RXpQYq3zvgN0QCI1DvBMBVV0UTw+p8Re9fsx
	ZaVeD9Uj7gn4z57CRgtAeZV6jC0Y9riWnYqYpkJZarji0qIllLqbnkYu+HgseO+h
	wfBcBTnNgpT38qYwFf1UsudophbNvw9pvMhHiBY/f82czTnnXtHg7uiRgVUCGHtQ
	ZR2Xuw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4m9jw5w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath10k@lists.infradead.org>; Wed, 02 Dec 2026 09:55:17 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f26dd2165so3112489885a.3
        for <ath10k@lists.infradead.org>; Wed, 02 Dec 2026 01:55:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796205316; cv=none;
        d=google.com; s=arc-20260327;
        b=I6o2Y+zXIBKPr8FKWiwGSCcznEJZTzBnklg/u86J02pQmM3roexBllfyJOte7uV+e0
         d1uSGSgN8jQ+Av+PJcAPKeNBOkhug5eCB5SPi/IUulqboqAkzuAhsGntx2jr7gWky8lR
         CjWNxOe67crVAUi/A+YvO1A5EmHHY4rjt0gbxuaLrfr8YswR/fromUgu75Bq8nh9GsYj
         F1oO988T8EJQn3U8qPvt5tZkKyogpMSnXdgkI+tu8H5bwlCnoQWzMrQ2HdaGmgdrRPMk
         Jh78FXbAbXR3OlEqa1p7w2via3jD2wLVav9TE1i//eA1zGA0XD2Hm7FO8qqgwf3QZBmp
         bZ2A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=HxhmJbf1QbF2AqNkZFyAtYBbWOBoJ977XsurPJXIli8=;
        fh=wzteE1pb6XUHnmxu25mmDiJ1wSQ3CBpti3CdPBD0IuI=;
        b=oIZeywF0fxKhcn8QRUL09xE1Aiy/HcNG1ezoOKCalmjjfiWTEtgiceHg+WKuxiE0co
         MwNNuZQ8kz9/4nSjzkUnJu6PLmyz661BR69N53QQcSPN5kNK5e6TxtnjuWkR9f/hodJ5
         c7jfAc/rzhnvdnojgvcTOrAkiyo8iTBy2xROKl925dwjljVrC4YLJISZUSEmvVM9hlQq
         El4NP+dWpdhDXoMa4Qrt88CBUhGW+MEDwm/qfaqb/KjrmJl8mqVoXrWZYdTtvvS054Eo
         543X7NawTjK3Ov0q5WhbbTUqswwUUNrPua12cu2/8kqZQaOCpIRqxsf97mvSSUdy02zm
         E4xA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796205316; x=1796810116; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HxhmJbf1QbF2AqNkZFyAtYBbWOBoJ977XsurPJXIli8=;
        b=VIBzm2ANYBoAZVw8ukBZBkjkklvhSWyucZB2BJnEdVQBvzTUFoxXnF3LDiE3ogNLLB
         3pIzt1Kgv2VjTOF8OoSgntDdfiSiR+X2VTNwWIp7XXJV8McKs+g8t/z9HVbKgYu8gzs0
         Peusl0ra6DbGAjkxlpxGjSXqv66XU/GtaeKVyikuck0Moynxqu3V6TrgrOnEM02V3B/n
         sn8ijPt9TXvx5rIZTqft++x7fxzbv95M4/E2KF8k7h1mAPsA/gfjchsAibXFGSYMgoLH
         VQj55kiU6ZIrcaWu8MxbViUXIJ+XLCGjDRLAYXaomOA+tW6pOsYsUIV2nrPSP1R18Mf5
         v4mQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205316; x=1796810116;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HxhmJbf1QbF2AqNkZFyAtYBbWOBoJ977XsurPJXIli8=;
        b=oJ96OKl/JmN+Jq+rsih+VauZSrHiqV2uFxnaGiAZWz+IvI6AQva0SCiL4+TEGA+dIu
         HnFEdQWQXtCzvlS08yrYdhadHSp2BFNk9cJiYmbtYQKFPnhtdcR79qImgj7jldMrq7al
         1FCmmfRZ5b0t7Bd9xnmV5BVuCBgmRIIinMcVkIrb8vGTVxw0gODQbFQpZ4aEtDbNFjS5
         HMNoWLKfzT83xL2GphCgkZ1kuj62kajYJ9Zxx3ZCsKSM/0O5kPcBV0yPgHp8GeLOO/9u
         pSpxggnsfiQHtIQKBd8h3RF+CMRAo3Ym7CYnjemeT5XOL4jtL3zirHKxPVP/Xh1HLRCz
         +uiw==
X-Forwarded-Encrypted: i=1; AL+hErF+bs/lI5rX3a4qVK35A04uHHPVyuww6aMxFdSObafLqIWfCJ4tOTFXlLkBbs1azBjBbvqHmNc=@lists.infradead.org
X-Gm-Message-State: APuU4Z9lckk3XpZ1CZbd6ZTwGeutyFRpN9yfM+MmwZ1etp5T5nqw1Mjx
	rc8lDjXKUxCLeUa7+WQiTxYwXmVH0g7PZPJjduiaXNQ3AaajjVaUlz4FnqEA3YlBNtykq1R89Je
	S82MqGHDaTUj3ixEFn4Av7EF7+mnFUjp2lbVvf8f/J5/mH5gSvAJXvC0xIdBeI0ryifdB/7lvbv
	x4NYTiod3A+xfiTn3gIggca1xe6X4VUbv5DaJS3Qy+9fN1Ci0LbONY
X-Gm-Gg: AZFdTZcAduISdnBjVPGgf1KRK4btmNgY7LP628qbt3VWsyiA9+SpXrO1/L2T2drKqdZ
	AVBeF4oYAtkGHl+KhU1CzAIh7dEquriROeMpJc4HISed71KWKlTcDl2L5OZ7Cae8SgznEgOT8rf
	sN5jLmQ+FS7aDxZnz9RZTEA0vo+1ht4nRFgP2KvHsaahXo1CwGUduNlpabSR5VMAOgckWUyqpQy
	RkdPKjJ4dU2VUmvfl1oLv6wDgjk5m7fiwIDBsewPgVz/lNNN4lExY55DAQq4mjSiN8M3ZLstic=
X-Received: by 2002:a05:620a:1301:b0:949:70c1:12fa with SMTP id af79cd13be357-949bab48b78mr7191485485a.72.1796205316421;
        Wed, 02 Dec 2026 01:55:16 -0800 (PST)
X-Received: by 2002:a05:620a:1301:b0:949:70c1:12fa with SMTP id
 af79cd13be357-949bab48b78mr7191482685a.72.1796205315926; Wed, 02 Dec 2026
 01:55:15 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201-recovery-v4-v5-0-f980968eec16@oss.qualcomm.com> <20261201-recovery-v4-v5-4-f980968eec16@oss.qualcomm.com>
In-Reply-To: <20261201-recovery-v4-v5-4-f980968eec16@oss.qualcomm.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 10:55:05 +0100
X-Gm-Features: Aa3M54ox2Xhr667xuwFl09e0x1CbHrZYsIGpQP6L4GsYMx8PoVP70rswNKWxYLA
Message-ID: <CAFEp6-0a7OZqynvqFJHb7mFWJLFr+-p5vX3ecJO325EqEpmF_A@mail.gmail.com>
Subject: Re: [PATCH ath-next v5 04/12] wifi: ath10k: wake blocked waiters when
 entering WEDGED state
To: Kang Yang <kang.yang@oss.qualcomm.com>
Cc: Jeff Johnson <jjohnson@kernel.org>,
        Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
        Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
        linux-wireless@vger.kernel.org, ath10k@lists.infradead.org,
        linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: iL-ypZtNzzE2XI5SqyW0mr020_jduNbl
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX3Msvk3wer/O9
 6PpFUtSyfNzcLMDdontc4K16IYNooy4Spo5P3jZfRwusFIFjXfHrmrpM9lke+kQxLOP6CSFQZWV
 kLIyXjZz6oSagLT2YkqQ2ziEebaBs/Y=
X-Authority-Analysis: v=2.4 cv=Y+1tIReN c=1 sm=1 tr=0 ts=6b0feb05 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8 a=a4m5kgtdxY4tjFFkCegA:9
 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: iL-ypZtNzzE2XI5SqyW0mr020_jduNbl
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfXw6xP6ZCcOjau
 rk73ehIlwsUfCu12MB0/eMiXiuCr9FmNHHwsUuj+OumjJs7X/TKelhd4knitJeViBQInrbOCz4Z
 6nBYopMLFeSwcf5Du646/Ed6nVA8+ldqpIEU0jhKFcNCgw2QHSu74IqNxJ07APQh+K1t6po0PCS
 aIU+J4f6HYqE3SPYEBVOWb55hHi7j6JF9id60UUMUj196J/PCiXjlKiUiIrH0YjeeIDKvIzznuF
 cQ5KHpY0KSEiJ3vfXXpr2ExiDLOZHPoCtFP6mmwfYgZOZQg5GHgXnQSiuqMR3RDbtVZRNxq4dz7
 fp0FxjXL8/nf6QKBIejgtl29E6/ZrY3DrC2HHD8gGHLexI5+Nq6wY5lxaeOJqxodxRfFmffOcG4
 f9I36M/+o9R+KSYuhYCThNIuPgg7rnpns9M+vgHe1TaXEEKOZ6nEoW1LRwXYDFwt+CNb8QhcmC2
 uF6BCG0PtF9Tud/3YMg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 spamscore=0 adultscore=0 lowpriorityscore=0 impostorscore=0
 malwarescore=0 priorityscore=1501 suspectscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020039
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_015518_529476_03B11DC9 
X-CRM114-Status: GOOD (  24.62  )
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 2, 2026 at 7:09=E2=80=AFAM Kang Yang <kang.yang@oss.qualcomm.co=
m> wrote:
>
> Commit c256a94d1b1b ("wifi: ath10k: shutdown driver when
> hardware is unreliable") added a fail-count based transition
> to ATH10K_STATE_WEDGED after repeated recovery failures.
>
> When recovery starts, ath10k_core_restart() sets
> ATH10K_FLAG_CRASH_FLUSH and wakes waiters already blocked at
> the time the failure is detected. However, additional waits
> may be created later while the recovery attempt is still in
> progress.
>
> If recovery ultimately fails and the device transitions to
> ATH10K_STATE_WEDGED, those later waiters continue sleeping
> until their individual timeouts expire even though no further
> progress is possible.
>
> On suspend/resume, these extra wait timeouts consume watchdog
> budget. Crash logs show cases where one or two such timeouts
> are enough to cause the suspend watchdog to fire before the
> driver finishes shutting down.
>
> Apply the same CRASH_FLUSH, queue-stop and waiter wakeup
> handling when entering ATH10K_STATE_WEDGED so blocked callers
> fail immediately once the driver gives up.
>
> Tested-on: QCA6174 hw3.2 PCI WLAN.RM.4.4.1-00288-QCARMSWPZ-1
> Tested-on: QCA6174 hw3.2 SDIO WLAN.RMH.4.4.1-00189
>
> Fixes: c256a94d1b1b ("wifi: ath10k: shutdown driver when hardware is unre=
liable")
> Signed-off-by: Kang Yang <kang.yang@oss.qualcomm.com>

Reviewed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>

> ---
>  drivers/net/wireless/ath/ath10k/core.c | 43 +++++++++++++++++++++++-----=
------
>  1 file changed, 29 insertions(+), 14 deletions(-)
>
> diff --git a/drivers/net/wireless/ath/ath10k/core.c b/drivers/net/wireles=
s/ath/ath10k/core.c
> index b617066df652..e907ca1aed3e 100644
> --- a/drivers/net/wireless/ath/ath10k/core.c
> +++ b/drivers/net/wireless/ath/ath10k/core.c
> @@ -2533,6 +2533,32 @@ static int ath10k_init_hw_params(struct ath10k *ar=
)
>         return 0;
>  }
>
> +static void ath10k_core_wake_all_waiters(struct ath10k *ar)
> +{
> +       complete(&ar->scan.started);
> +       complete(&ar->scan.completed);
> +       complete(&ar->scan.on_channel);
> +       complete(&ar->offchan_tx_completed);
> +       complete(&ar->install_key_done);
> +       complete(&ar->vdev_setup_done);
> +       complete(&ar->vdev_delete_done);
> +       complete(&ar->thermal.wmi_sync);
> +       complete(&ar->bss_survey_done);
> +       wake_up(&ar->htt.empty_tx_wq);
> +       wake_up(&ar->wmi.tx_credits_wq);
> +       wake_up(&ar->peer_mapping_wq);
> +}
> +
> +static void ath10k_core_enter_wedged(struct ath10k *ar)
> +{
> +       ar->state =3D ATH10K_STATE_WEDGED;
> +
> +       set_bit(ATH10K_FLAG_CRASH_FLUSH, &ar->dev_flags);
> +
> +       ieee80211_stop_queues(ar->hw);
> +       ath10k_core_wake_all_waiters(ar);
> +}
> +
>  static void ath10k_core_recovery_check_work(struct work_struct *work)
>  {
>         struct ath10k *ar =3D container_of(work, struct ath10k,
> @@ -2547,7 +2573,7 @@ static void ath10k_core_recovery_check_work(struct =
work_struct *work)
>
>         ath10k_err(ar, "recovery did not complete in %u ms, will shutdown=
 driver!\n",
>                    jiffies_to_msecs(ATH10K_RECOVERY_TIMEOUT_HZ));
> -       ar->state =3D ATH10K_STATE_WEDGED;
> +       ath10k_core_enter_wedged(ar);
>  }
>
>  void ath10k_core_start_recovery(struct ath10k *ar)
> @@ -2608,18 +2634,7 @@ static void ath10k_core_restart(struct work_struct=
 *work)
>
>         ieee80211_stop_queues(ar->hw);
>         ath10k_drain_tx(ar);
> -       complete(&ar->scan.started);
> -       complete(&ar->scan.completed);
> -       complete(&ar->scan.on_channel);
> -       complete(&ar->offchan_tx_completed);
> -       complete(&ar->install_key_done);
> -       complete(&ar->vdev_setup_done);
> -       complete(&ar->vdev_delete_done);
> -       complete(&ar->thermal.wmi_sync);
> -       complete(&ar->bss_survey_done);
> -       wake_up(&ar->htt.empty_tx_wq);
> -       wake_up(&ar->wmi.tx_credits_wq);
> -       wake_up(&ar->peer_mapping_wq);
> +       ath10k_core_wake_all_waiters(ar);
>
>         /* TODO: We can have one instance of cancelling coverage_class_wo=
rk by
>          * moving it to ath10k_halt(), so that both stop() and restart() =
would
> @@ -2650,7 +2665,7 @@ static void ath10k_core_restart(struct work_struct =
*work)
>                 /* hw restart might be requested from multiple places */
>                 break;
>         case ATH10K_STATE_RESTARTED:
> -               ar->state =3D ATH10K_STATE_WEDGED;
> +               ath10k_core_enter_wedged(ar);
>                 fallthrough;
>         case ATH10K_STATE_WEDGED:
>                 ath10k_warn(ar, "device is wedged, will not restart\n");
>
> --
> 2.34.1
>

