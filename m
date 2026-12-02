Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FD14606A332
	for <ath10k@archiver.kernel.org>; Wed,  2 Dec 2026 09:51:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lFRTTRdd;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mXPm3CwU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=P8BHdK2G
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=zIBDG5KS2tgP3syxG2GVcPbYgIMuBQd9CjSEPAzsqXE=; b=lFRTTRdd4L7yKp
	3eHwFRvbLu2KQw17IrW/NOhikhMx7u1A2Hcjg1DuxLlEeWj/mLIL+BSGSVgfXv72jWsoNWq1q7LA/
	O5bYddkEuQKNJbEzBP0njhZd+63D9c54RlziBfeXQdGqYTziEyiV7SIkwprNIlzYiKpgSWGcPOWAv
	pgpIwmh0l6AAkGYeEhijnivWoBjwXJCsAEBjtkULWGrTsYcp8kNdnmBmsShD/qgm812xFt3QKk0pb
	AVvoI3MNGXctZ4j9FKBMjmeIBKfrX0zDJiQSYPZAp54kRoRo94n2mvmzVKOQMg9+dcD5XN+qlXpkn
	n4mkkzPO2zpTrOSBQkUw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYh05-0000000Auip-3f18;
	Wed, 02 Dec 2026 09:51:45 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYh03-0000000Aui7-2mcV
	for ath10k@lists.infradead.org;
	Wed, 02 Dec 2026 09:51:44 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26p2h2854615
	for <ath10k@lists.infradead.org>; Wed, 2 Dec 2026 09:51:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	zIBDG5KS2tgP3syxG2GVcPbYgIMuBQd9CjSEPAzsqXE=; b=mXPm3CwUWiqb+RUv
	J7t13VaV8gP96rwQK5rZ92Id5zlloZqw5PBd84pEOpL/RqGMrzxglN3l59+yX5Ky
	DLCiyHKzXT9wFabEYWcaGlgkqRwEfAqNJNUL4nLZl4jUiUZM2FHbqTbsAAdiRfMc
	HXRNlRcET88hTlCPG5DkkLrVSfhSuNBnlA99/bb3quNS2gu5W+VXmMn93MjS+wBF
	v9UosZCzQZN6w0GdxgQqkUsPFHzBNmIPmYy0BTaRiJxOZKNi/+kqOO1GXaINNVIJ
	j8TRnNo7j1HzNlAFjuL4zYUL2KqyE+o6iTuhp2DBahpxMLjYzFM1ns7BVbjwEO0I
	VW5MFw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4kyb09e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath10k@lists.infradead.org>; Wed, 02 Dec 2026 09:51:42 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94970ad532bso1268534685a.0
        for <ath10k@lists.infradead.org>; Wed, 02 Dec 2026 01:51:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796205101; cv=none;
        d=google.com; s=arc-20260327;
        b=LUa+HKX1Gj12Gs8FEEvM9lxQRpGyIOnb90bmkq9F9gkAg8Gsx6LNcv7K0WutDbSFMm
         ZXmT6mkN8LUtY0LbY2gGDA2+bfwBCsgeXztX/cJReTcWqQ/o/7Su5EEBZ0qM94IqW9yD
         AJsYM8YQKXO5Ysrprk5WSQYzszt8WKUjdotghv3dz7n672DrQFl9rubZwPqkChZ+gVTM
         f5eP4ykgeWhYBpsvsQlz+36OlrBXvlqMhpUNQLHHHSSPYM+qgTX++SfuH6xHVgmF6rrK
         9mH8i3oHdC9k8uuHCvTZg16udgzc5cj1v9vQ+RIIBxe77o2Blcxov76LxaUFT/jV6GIv
         hVrA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=zIBDG5KS2tgP3syxG2GVcPbYgIMuBQd9CjSEPAzsqXE=;
        fh=MU6lTjkTJU8Ykaia7hYg5ki249NgZOGmbsFVN4eW7ps=;
        b=IFvKlG3qX7oC8Ob5YFgrySiQ44PVp0S6KoXVYbvMO/sWQ6sdlm5/Wcl4wNGoth94pg
         1ZmwQwXyaozWlXPhYlS3t/HOUxd6m6l+MOPR5Kw6FevGE6UgB45SombJxEJsxl7BJZXs
         i+iZIcQDJRM1iGsiocAwzd+mhwND0kGEtt/XBVm3zxUuAoPejKnFsQ+F3I4RQrNQ+KiJ
         1yH1y6NGu/48uSnopPgkpUFJX75P3K7dGX+kLHGeKh5qGb9yr5Q68SUAmlZvQoRTEYln
         gXzqnHM1qLgfj7lPNkTVj1i0m5pBGCyI7w6+qxOxIctB06Vxa0ThU0i5iaam3rirfOsH
         3gJQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796205101; x=1796809901; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zIBDG5KS2tgP3syxG2GVcPbYgIMuBQd9CjSEPAzsqXE=;
        b=P8BHdK2GOjgcttHHUZxVFZPSje9V0MoK+DD64RbI0c9UBZMrwGXyPEfXRlLEr2Pz1V
         f/UfzmoagiDNbROfvKuKZYqHDmaOzhEILIlnGu6uAQgbfCQu7gh3pTVqv2klN+Yi+ycC
         WDiGhCv+D6jakejLglbUP/L991ESx6v9xliKpjYvtQm/3ITN4CjnR9chu4bZMunPUa3h
         veQVF+oEBokfdXDF4TYv+8Ctg5XHG77f10nWK3RORXjbgmtqEyfSmDox4ug0estt88qe
         v4/pshPDX/ZoAl3wuOyQdgn6pWvEf45MzwPWUaU2XBwu7rtfEBSx561v0Le9ynkKKYJR
         5Caw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205101; x=1796809901;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zIBDG5KS2tgP3syxG2GVcPbYgIMuBQd9CjSEPAzsqXE=;
        b=HqLG2FcpfrXeJJ5bW/GRn8ZQeDUd/L8Q+l9s+0zXdvUHO/alB/S/uhW7ALZA42pyd1
         aSU/ZRGX/ohRGJaQhq/Xt+Qmu+8chOOQ540pqjded960KPqdbaHyi0hDqv6APIHTCMT+
         R860+Ef6gpmdT6NCh58/a9JEkMGmUp+BBpL2U1o+ik1gZze6MgqxKU0BBqYaDLAOjhQ0
         7gjciNPyZKHCbT9d4gs5Ct/nI3W+RuFEwUXk4tz8wpOZJa96bf3pnoufAMOzqRtCtlHT
         mqjTstr3vHu9SbC8xJlPP/lljYVKQFdGpMX4IDFSd9neIRZgUTCIOS3qchOrR8/SFi6j
         ymdA==
X-Forwarded-Encrypted: i=1; AL+hErFZoGe36d7tV7HeWX81qrAPj2XS0ra27bItCQunY3k7rkpUAmiwqbZqanQTF8rTueMVRhfbYUg=@lists.infradead.org
X-Gm-Message-State: APuU4Z/hNqG8S6nwzLgkJo4BiHk4Su8v3Owg7LLka4DrsdRF6CbJM4sY
	pKHUspF5iGFCym/LQLEreyy2rXJ8pEndTEwVybUEX8auo4pQubJ3ACr53OXDogcVuLWs/Xaq1Fp
	MpAcv5a7zc5YO3A3IDBlsqa71tWp8ue6ExpgM3s0gAv2OVSTOUaCV9Dw2xa/dA9asGcT25i+rk7
	Sqt68N6srtZyE0AvsqMjHnRePkT+jv2EoidpFDSUc=
X-Gm-Gg: AZFdTZfC6iGXUo25Re+Eeycxyt5JLANvbU3epbLTzfYNhL12HWYHIU+tDA/ul9RHur7
	VNjrBn9KTaD326DfC5i/bC5qrvjq4ebVHYZA1gbBehB8/DXoe2qjszwOonDZKd+hPA7x9A8KVtp
	rRoatHwUuk9Rwqdp4dETY9r8pz6qrCtyCS3iE5eBUPMf5WNczwIL6cHi7FRlikaMFuD3kq98HHi
	ZEFpJHU9Uh0u0lFcKDesSxrkA0lGp57lew35i+PH9ml6QVq7XbRMFlu4XHusktI3DbKMBqJa24=
X-Received: by 2002:a05:620a:171f:b0:93f:1dbf:6cec with SMTP id af79cd13be357-949ba9f9892mr6936547185a.36.1796205101134;
        Wed, 02 Dec 2026 01:51:41 -0800 (PST)
X-Received: by 2002:a05:620a:171f:b0:93f:1dbf:6cec with SMTP id
 af79cd13be357-949ba9f9892mr6936543985a.36.1796205100533; Wed, 02 Dec 2026
 01:51:40 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201-recovery-v4-v5-0-f980968eec16@oss.qualcomm.com> <20261201-recovery-v4-v5-1-f980968eec16@oss.qualcomm.com>
In-Reply-To: <20261201-recovery-v4-v5-1-f980968eec16@oss.qualcomm.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 10:51:28 +0100
X-Gm-Features: Aa3M54qzEsm-Wyek8cYwwWSplqtvCX14HD-8y71ZsNjYxU5F_byawFLi-fSmWqU
Message-ID: <CAFEp6-00VSLJVu5a6Ngy=Gqs-Ls_6UeWJaDegDRnjEi6TT1+nQ@mail.gmail.com>
Subject: Re: [PATCH ath-next v5 01/12] wifi: ath10k: fix SDIO aux workqueue
 starvation in recovery detection
To: Kang Yang <kang.yang@oss.qualcomm.com>
Cc: Jeff Johnson <jjohnson@kernel.org>,
        Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
        Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
        linux-wireless@vger.kernel.org, ath10k@lists.infradead.org,
        linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=O8ysLx9W c=1 sm=1 tr=0 ts=6b0fea2e cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8 a=pNWYgUX5bEfxA1nOEJEA:9
 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX2miidaStKFjD
 7S62wXr9YOCSaCbJXs5UJ4p86OalvJe4ij1ITSeHRnM4BfJ1CrNn6k9+N3JoJtrkda2tAw52CPy
 F53OnzYi4vvXPSEoa6a3Sa30cRUpKew=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX1PnlQocabH13
 yGygbeHXGhhKvHyCwlNcKVeR0r23Y+oPoG5Pv/0QmjhtO4CRlGCOSK1brz6YIgk2w/tNJcRPZYG
 TRR2KR9vw8NEJe4U43NkUnl0uqLPmcG9r4/TwUfdKnresWf+R2N36ZkWPIW0dkcPXE2wDaWNqyv
 lixJqsGCEsf+u4DOXT5Gc90Edlfr0ivRNMN447B5ZoH62ZobmlBwMtszYzBmRx5YAT7HdxVvOWH
 YfQL7yAxzcH0XiH6jKnyf5nPl22iVL9L7X3m51zzMHTARbxDVmtASVveVuc7Aq8slu/Bar/LQZ0
 7Gm75bbNs5RI/5EZUHV3s6KYGjmmdDi1NbHMgV3BgXxTmftCpWpX2QvDo3c0acVz2ygDkowLyD1
 J1aNSDi1td336yuL7hRMna/heJ5lID4SsDWfNCqeX2A8lnGKl+i59DjtlcaBGOeD5sWxX9ksagv
 l9KNkTmRrgvnR1SuyGQ==
X-Proofpoint-ORIG-GUID: 5VzzfNckQURvckt_LdKMwbs1ECafrX2Z
X-Proofpoint-GUID: 5VzzfNckQURvckt_LdKMwbs1ECafrX2Z
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 adultscore=0 spamscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020039
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_015143_711478_0F29BD78 
X-CRM114-Status: GOOD (  35.49  )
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
> Recovery monitoring runs on workqueue_aux, which is also
> used by SDIO RX dispatch and WMI SERVICE_READY handling.
>
> A single firmware crash may generate multiple recovery
> triggers. Recovery detection currently handles each one by
> waiting for recovery completion on workqueue_aux. On SDIO,
> this blocks the same workqueue needed to deliver recovery
> traffic, preventing recovery from completing.
>
> As a result, otherwise recoverable firmware crashes fail
> with:
>   ctl_resp never came in (-110)
>
> Treat duplicate triggers as part of the same recovery attempt. Use an
> atomic compare-and-exchange on pending_recovery so only the first
> trigger starts restart_work.
>
> Convert the recovery monitor to self-rearming delayed work. While
> recovery remains pending, the monitor periodically checks its state
> without blocking workqueue_aux. Cancel the monitor when recovery
> succeeds or the device is stopped.
>
> The monitor is armed for every trigger, so ath10k_core_restart() must
> also disarm it when the device is in ATH10K_STATE_OFF and there is
> nothing to restart, for example because ath10k_start() failed after the
> firmware crashed while booting. Otherwise the stale pending_recovery
> blocks the next real recovery and the monitor eventually marks the
> device WEDGED even though it is only not started. Clear it there, and
> arm the monitor before queueing restart_work so the cancel cannot run
> before the monitor is armed. This case was found by code inspection and
> has not been reproduced.
>
> Tested-on: QCA6174 hw3.2 PCI WLAN.RM.4.4.1-00288-QCARMSWPZ-1
> Tested-on: QCA6174 hw3.2 SDIO WLAN.RMH.4.4.1-00189
>
> Fixes: f35a07a4842a ("wifi: ath10k: move recovery check logic into a new =
work")
> Signed-off-by: Kang Yang <kang.yang@oss.qualcomm.com>

Reviewed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>

> ---
>  drivers/net/wireless/ath/ath10k/core.c | 71 +++++++++++++++++++---------=
------
>  drivers/net/wireless/ath/ath10k/core.h |  2 +-
>  drivers/net/wireless/ath/ath10k/mac.c  |  9 ++++-
>  3 files changed, 49 insertions(+), 33 deletions(-)
>
> diff --git a/drivers/net/wireless/ath/ath10k/core.c b/drivers/net/wireles=
s/ath/ath10k/core.c
> index 2aa18adb31cc..ab461aaf5c01 100644
> --- a/drivers/net/wireless/ath/ath10k/core.c
> +++ b/drivers/net/wireless/ath/ath10k/core.c
> @@ -2535,48 +2535,51 @@ static int ath10k_init_hw_params(struct ath10k *a=
r)
>
>  static void ath10k_core_recovery_check_work(struct work_struct *work)
>  {
> -       struct ath10k *ar =3D container_of(work, struct ath10k, recovery_=
check_work);
> -       long time_left;
> +       struct ath10k *ar =3D container_of(work, struct ath10k,
> +                                        recovery_check_work.work);
> +       int fail_count;
>
> -       /* Sometimes the recovery will fail and then the next all recover=
y fail,
> -        * so avoid infinite recovery.
> -        */
> -       if (atomic_read(&ar->fail_cont_count) >=3D ATH10K_RECOVERY_MAX_FA=
IL_COUNT) {
> -               ath10k_err(ar, "consecutive fail %d times, will shutdown =
driver!",
> -                          atomic_read(&ar->fail_cont_count));
> -               ar->state =3D ATH10K_STATE_WEDGED;
> +       if (ar->state =3D=3D ATH10K_STATE_WEDGED)
>                 return;
> -       }
>
> -       ath10k_dbg(ar, ATH10K_DBG_BOOT, "total recovery count: %d", ++ar-=
>recovery_count);
> -
> -       if (atomic_read(&ar->pending_recovery)) {
> -               /* Sometimes it happened another recovery work before the=
 previous one
> -                * completed, then the second recovery work will destroy =
the previous
> -                * one, thus below is to avoid that.
> -                */
> -               time_left =3D wait_for_completion_timeout(&ar->driver_rec=
overy,
> -                                                       ATH10K_RECOVERY_T=
IMEOUT_HZ);
> -               if (time_left) {
> -                       ath10k_warn(ar, "previous recovery succeeded, ski=
p this!\n");
> -                       return;
> -               }
> +       /*
> +        * Pure monitor: only ath10k_core_start_recovery() starts a fresh
> +        * cycle. Bail if there is nothing in flight.
> +        */
> +       if (!atomic_read(&ar->pending_recovery))
> +               return;
>
> -               /* Record the continuous recovery fail count when recover=
y failed. */
> -               atomic_inc(&ar->fail_cont_count);
> +       /* Record the continuous recovery fail count when recovery is lat=
e. */
> +       fail_count =3D atomic_inc_return(&ar->fail_cont_count);
>
> -               /* Avoid having multiple recoveries at the same time. */
> +       if (fail_count >=3D ATH10K_RECOVERY_MAX_FAIL_COUNT) {
> +               ath10k_err(ar, "consecutive fail %d times, will shutdown =
driver!",
> +                          fail_count);
> +               ar->state =3D ATH10K_STATE_WEDGED;
>                 return;
>         }
>
> -       atomic_inc(&ar->pending_recovery);
> -       queue_work(ar->workqueue, &ar->restart_work);
> +       /* Recovery still in flight; check again later. */
> +       queue_delayed_work(ar->workqueue_aux, &ar->recovery_check_work,
> +                          ATH10K_RECOVERY_TIMEOUT_HZ);
>  }
>
>  void ath10k_core_start_recovery(struct ath10k *ar)
>  {
> -       /* Use workqueue_aux to avoid blocking recovery tracking */
> -       queue_work(ar->workqueue_aux, &ar->recovery_check_work);
> +       if (ar->state =3D=3D ATH10K_STATE_WEDGED)
> +               return;
> +
> +       /* SDIO raises several triggers per crash; only the first one win=
s. */
> +       if (atomic_cmpxchg(&ar->pending_recovery, 0, 1) !=3D 0)
> +               return;
> +       ath10k_dbg(ar, ATH10K_DBG_BOOT, "total recovery count: %d",
> +                  ++ar->recovery_count);
> +       /* Start a fresh failure budget; the last cycle may not have comp=
leted. */
> +       atomic_set(&ar->fail_cont_count, 0);
> +       /* Arm the monitor first; restart_work may cancel it. */
> +       queue_delayed_work(ar->workqueue_aux, &ar->recovery_check_work,
> +                          ATH10K_RECOVERY_TIMEOUT_HZ);
> +       queue_work(ar->workqueue, &ar->restart_work);
>  }
>  EXPORT_SYMBOL(ath10k_core_start_recovery);
>
> @@ -2655,6 +2658,9 @@ static void ath10k_core_restart(struct work_struct =
*work)
>                  * or if the crash happens during FW probing
>                  */
>                 ath10k_warn(ar, "cannot restart a device that hasn't been=
 started\n");
> +               /* Nothing to restart; drop the stale pending_recovery. *=
/
> +               cancel_delayed_work(&ar->recovery_check_work);
> +               atomic_set(&ar->pending_recovery, 0);
>                 break;
>         case ATH10K_STATE_RESTARTING:
>                 /* hw restart might be requested from multiple places */
> @@ -3769,7 +3775,7 @@ struct ath10k *ath10k_core_create(size_t priv_size,=
 struct device *dev,
>
>         INIT_WORK(&ar->register_work, ath10k_core_register_work);
>         INIT_WORK(&ar->restart_work, ath10k_core_restart);
> -       INIT_WORK(&ar->recovery_check_work, ath10k_core_recovery_check_wo=
rk);
> +       INIT_DELAYED_WORK(&ar->recovery_check_work, ath10k_core_recovery_=
check_work);
>         INIT_WORK(&ar->set_coverage_class_work,
>                   ath10k_core_set_coverage_class_work);
>
> @@ -3806,6 +3812,9 @@ EXPORT_SYMBOL(ath10k_core_create);
>
>  void ath10k_core_destroy(struct ath10k *ar)
>  {
> +       cancel_work_sync(&ar->restart_work);
> +       cancel_delayed_work_sync(&ar->recovery_check_work);
> +
>         destroy_workqueue(ar->workqueue);
>
>         destroy_workqueue(ar->workqueue_aux);
> diff --git a/drivers/net/wireless/ath/ath10k/core.h b/drivers/net/wireles=
s/ath/ath10k/core.h
> index dfee432615eb..e8fcbef38ca6 100644
> --- a/drivers/net/wireless/ath/ath10k/core.h
> +++ b/drivers/net/wireless/ath/ath10k/core.h
> @@ -1207,7 +1207,7 @@ struct ath10k {
>
>         struct work_struct register_work;
>         struct work_struct restart_work;
> -       struct work_struct recovery_check_work;
> +       struct delayed_work recovery_check_work;
>         struct work_struct bundle_tx_work;
>         struct work_struct tx_complete_work;
>
> diff --git a/drivers/net/wireless/ath/ath10k/mac.c b/drivers/net/wireless=
/ath/ath10k/mac.c
> index 8e604697d6c2..c224d3db10f6 100644
> --- a/drivers/net/wireless/ath/ath10k/mac.c
> +++ b/drivers/net/wireless/ath/ath10k/mac.c
> @@ -5427,7 +5427,11 @@ static void ath10k_stop(struct ieee80211_hw *hw, b=
ool suspend)
>         cancel_work_sync(&ar->set_coverage_class_work);
>         cancel_delayed_work_sync(&ar->scan.timeout);
>         cancel_work_sync(&ar->restart_work);
> -       cancel_work_sync(&ar->recovery_check_work);
> +       cancel_delayed_work_sync(&ar->recovery_check_work);
> +
> +       /* Works are cancelled; clear stale recovery state for next start=
. */
> +       atomic_set(&ar->fail_cont_count, 0);
> +       atomic_set(&ar->pending_recovery, 0);
>  }
>
>  static int ath10k_config_ps(struct ath10k *ar)
> @@ -8170,6 +8174,9 @@ static void ath10k_reconfig_complete(struct ieee802=
11_hw *hw,
>                 ar->state =3D ATH10K_STATE_ON;
>                 ieee80211_wake_queues(ar->hw);
>
> +               /* Cancel the monitor first so it cannot bump the count a=
fter reset. */
> +               cancel_delayed_work_sync(&ar->recovery_check_work);
> +
>                 /* Clear recovery state. */
>                 complete(&ar->driver_recovery);
>                 atomic_set(&ar->fail_cont_count, 0);
>
> --
> 2.34.1
>

