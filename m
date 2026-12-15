Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1510E606A31D
	for <ath10k@archiver.kernel.org>; Tue, 15 Dec 2026 11:03:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CWQ9vQwc;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IlXQkXXG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jEf0Fc0T
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=1MlQQZ5fTurATIPS0eBNzQGIqYC1WeOWvEgPnwC/Lwg=; b=CWQ9vQwcDd3cyY
	KiDsL2IhTrYNmrsx+Hi+NS3y+t18OTWzJpGKfvpBi9FNx9M8sdSJ+fDRXpPhqKhCmm/j7zb+FWyn+
	flFjvr3IKasdG97IxbFE6htwr2Dqw9KN6QYPwyPlFutpq4LaGDvBzy5KeCVHR679aP3XOlmBMn6vF
	xkjIS8m22cKlNWI92bUhCrtL4d0TFqDUKKQeu9jSfB323psk1DERSaEC1S79UKCpLmwpXuf+Yl2Rz
	MB96R0g8ugU2/Q8S9k222oeSjh9e8srdQ+ksgDvlq/SWBiZlyES7VFZ/hTgvGjTa8K8bbOOcb/G3e
	o5+OPiLJHqH1+5IQL/Zg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQJ8-0000000AHi1-3JOD;
	Tue, 15 Dec 2026 11:02:58 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQJ5-0000000AHhG-3jIQ
	for ath10k@lists.infradead.org;
	Tue, 15 Dec 2026 11:02:57 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF8kTJg4125708
	for <ath10k@lists.infradead.org>; Tue, 15 Dec 2026 11:02:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	1MlQQZ5fTurATIPS0eBNzQGIqYC1WeOWvEgPnwC/Lwg=; b=IlXQkXXGM4t1j9SQ
	Jsrq0bNtkIOrl5GKrmfymZghxt1sebALdQd1TSSYb4hATVYun8rRlUlte9o4jG0m
	TJ5VxuKID8aQ04035+SqIuoOW3QI9jBZyt7dRYVfqUuBxPKlU/PngA/BCXtzTYrm
	aKzuWQIvn5LHOZMC/t5rz5dgpRdWTMOkbU6C+7nQ1qadetzsaibG/0hPiKcjTCRy
	JegkgiQgYOro7QINC0CiGOuQbPFn67cW26/e9uerhV6clZptAyq9homvKGTmQFIX
	KmFYxNj/4L+9lqoo1GsWT0Pycry1eBncY4dCgK7aFdqQCth+zO7rE1UlDbvvDisk
	sdiT6g==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuf2d2p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath10k@lists.infradead.org>; Tue, 15 Dec 2026 11:02:55 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-944138ed63fso108752285a.3
        for <ath10k@lists.infradead.org>; Tue, 15 Dec 2026 03:02:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797332574; cv=none;
        d=google.com; s=arc-20260327;
        b=acULWYeZAZnvr8kINO89kkCX1/6SyUaBuhggPSykSGDgQUKGVFoAaxacfn0ZHS16dN
         IQGkDYLKYYTSMx7ZQXXAlBY4xNY5qCKn3MJorhJBzfgAdYLiVsMu6RL0W3cv3vpjgRaR
         GBjK+/3cvJWH3b3bDahQ1iF6PvWdfrnOSMm1j4JW3rZ3a8Z3r0TmbsrZOSXdUuEB5kTC
         qf7TqHVcaBTNuV8hKEtAEtlm+m0n3hxKjEeskzyGXm+q3xcJs078fAxkuckjuZm8Y6FR
         rkyyYI+2FYNEQZbiVCoj3v6J6plJQ6lTrVm8lCKyy3YoiDZsTij+vtlWxrfCevIYhaCw
         PJxw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=1MlQQZ5fTurATIPS0eBNzQGIqYC1WeOWvEgPnwC/Lwg=;
        fh=wVGbRJ18XUEyQx/0ReKv9CxiDJVNlV2MtFGgMbiQgvw=;
        b=QmdHd5247aB3eYonDcU2c7E73BS+zYc+2TmCsdx49I0xYJpwYuWU2pTq6RcSsepaXx
         KU5Z+Xz3/XS8coidLI6SkeOe3aZLB83scKwmZ/XYWnJzTxAdZTEZasuCQLWYlhd77jOq
         3cJ8Lw0MXxf3YvIlvArrwTTjJMMq/q7vqBx4EUP09D8pTt0D7EyZ1WRDiLzMaeEKSt1g
         lyVuyc0pRsTfHtBPSp3zSB7ja+kaSJC4xABrbe2n3RC9Hf4ebg3/LdOnMbrkqKZTlmlc
         90G3lY/kDB2kTeVOfvE0c8ZEO3wW0FLcNYqg8POJ/abjWXPYzKu5B+H29ywccp37I2TY
         wBRA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797332574; x=1797937374; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1MlQQZ5fTurATIPS0eBNzQGIqYC1WeOWvEgPnwC/Lwg=;
        b=jEf0Fc0TtGipZPlpzjj1w/Es4BQGGvWiTXObJnSGmoLkLaHsDnhzyH8PhSY9sUouN5
         ZJdFvq5+33dFsNKdGrCHqNC5INdbr8EsuqC9lPUn7+yYNEJtxEY5Zs4tU2j1l9jhOP1+
         OpbXEamOZuQ/F1y+2OOgK4bExHvyEIlEhAwXWZuezEuMxUrTgyS8pD+45X1lhlagSXof
         mbNncFQdw4osy7NBKAJVXx0jEo7IDfLF92nP8ct83fy5+FJslN2yiSPxEg9E5ctO/qIG
         p2eu4FQVfd3B1bMwqPAzkA2Zv7CIye/hNgx4rD8XrorTI/8Cadm+xtRqICtCXsFEWyCX
         qcGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797332574; x=1797937374;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1MlQQZ5fTurATIPS0eBNzQGIqYC1WeOWvEgPnwC/Lwg=;
        b=AmtIW/6e7hiQz1DAoC+ufdOgrMOepEv5QDZw6jPdW/hL5u4XTQgJsxGYchRAsLJpil
         G2rl3BZBdDfsLeTshwz9dYxazvnWVXS0xB47ncrjQIaTxf1/WopkF+V4wFNgpehaP6uv
         dF02MRKToWDtt5BXO2+9lbS/k8AzjGRZ67z6TP/j8foTEd4aJQDq4fh8RFAEZT8jzoD/
         r8ooIFgs6MtNuiKpNUmdekr3fBSi+bFCwDBoQDWJc+bK0WbhKR7zd8KuJw5qsItFDbcF
         MOFoZyrlQGC4RDrR64Mk671Qm0I8QUDCQiVabfVy2Lcpl+DV4PgFPDXzsrnbqJ7QuOe4
         vdjA==
X-Forwarded-Encrypted: i=1; AL+hErEX+bO9mf8vulziuhIsrt8gaizYYqazMX64ZJjQSc2C7CaebqcoxsOvxanXtp4TcHrWFhqK714=@lists.infradead.org
X-Gm-Message-State: AB4q+uGKKvka8D8fpqHng4C+oC4TiVX9jQE/+xLBvyRZqPXwizSeoo1G
	l/S+Lcm240nTIFqYrvvDO3/JfurIqIfUvdyCCdZwi3q1agEAEtPAK9jBoFvgWKXp0nntxBfjIsu
	BeSMCLPBPG8BKvMmAB9BIUJIim1rVBuO70x3VtfdLy5zqv0kjchprLg1Cy8zabWJz6LklTI3IhT
	KreLsC7XT/2ZbD6pY5Y0/L0iUOd6zfCcU695ctnCS8h6Fdp/ajuS+2
X-Gm-Gg: AZFdTZd64Eqdt6EJ1Rv1m52iBqGns1uT1ZwoJbE3UKuankOYedlxlp8E3Wxtma1Dopd
	/0tHsSosbVh0/xzhFax+W9AUGw9qkP00jPNMLOJFSKpzTYWbw2G8+877bLgp5k01S4zv96nA8BJ
	tgn5SuDnFZ7+rQxuqYMxJncv7Bt4MlaR84z8HhwOvUAFWXc07mLLiQYh19DgMhWZycuyXv9m20X
	hyF/2sm+81k6FzfKiJDWwj77uwOYcT2g+zbR6hh8ZUkb4uPoWaEMKIeIcV/x2VYF8hIj6ZbLKXP
	ExPRZDS8k2+E1XvcgLiHOpjk5o8SD8pXTxChUGw=
X-Received: by 2002:a05:620a:40d2:b0:949:7c8c:54d1 with SMTP id af79cd13be357-94b003e5c9dmr1887057985a.52.1797332574166;
        Tue, 15 Dec 2026 03:02:54 -0800 (PST)
X-Received: by 2002:a05:620a:40d2:b0:949:7c8c:54d1 with SMTP id
 af79cd13be357-94b003e5c9dmr1887049485a.52.1797332573378; Tue, 15 Dec 2026
 03:02:53 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261114090737.64348-1-tomaspaukrt@email.cz> <20261114090737.64348-4-tomaspaukrt@email.cz>
In-Reply-To: <20261114090737.64348-4-tomaspaukrt@email.cz>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 12:02:42 +0100
X-Gm-Features: Aa3M54o5yFbxxeE4zMt9lhD6cuTEFJ3nLCMZNW7cn72lK8ZsTDfoJ34jZZ5XUcs
Message-ID: <CAFEp6-1eT=9jfkxUqEGVe-nTbqts3oQCnz=H7rUaHMp_yvQWpg@mail.gmail.com>
Subject: Re: [PATCH ath-next 3/6] wifi: ath10k: usb: start the firmware only once
To: Tomas Paukrt <tomaspaukrt@email.cz>
Cc: jjohnson@kernel.org, linux-wireless@vger.kernel.org,
        ath10k@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=cuoOAF4i c=1 sm=1 tr=0 ts=6b211e5f cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=eoimf2acIAo5FJnRuUoq:22 a=jXTV2P7dOH58MDJuLy4A:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-GUID: 0LYKq6cd27BpgR2dCUT0neC4zw9h4sxJ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0MyBTYWx0ZWRfX+9G7lcE9zviL
 Y7p20XZqw2ohUOyxOuGM5dn9jb1V6/H7spwMSLNilEAVwN94HU3WFOfCJ+8UiufBA9m7mxdbz8M
 o0xxfooiRlDPDmdAq1XRN3CPx7QphHA74M7fJPybhq5qV+SIZ+WBABXLB6j3vSNpWAYcAIgIMPY
 vO3aqP3erh0DhBdkZJn8trApeyWTS06FjY1FZ7o3de3vGA7YPHGZJ3qHquPNYV3ep0qq0KMG07q
 gqocwnBWQRJqPZbyfkRE2vGg102yDnGdTWO+RfZuQ1IXVBXKjQKOSAKsr1Vj36ZkGSokH4HbV0D
 ndqBz8dGg8h1/I6mWAGSlO7tXsXCKiISNSy8H8lI0Q5k2fT1GhQHj6LOVHwkaPdlCRdUGulf9zo
 3RATrPcCuGQ68ZrvkPH7fj/y7Bu3NRN0VBVF+Siyzal626UNvnjz+/9PDkyOmikJgs/9J/mbqpL
 lDq+eDV3Ulvk/No5Fgw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0MyBTYWx0ZWRfX4P9kiAgbVpJU
 2pCqZLVhvgVu9wxF5wXxpmaPjtevJzxY6r8e8tK3aPHOZNFJE36+PJ1f5CG9IHbPVV3X80Mr2lp
 AyTCZiAsfi3jykNhJzn6d69ltagPCCE=
X-Proofpoint-ORIG-GUID: 0LYKq6cd27BpgR2dCUT0neC4zw9h4sxJ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 adultscore=0 bulkscore=0 malwarescore=0
 lowpriorityscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150043
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_030255_991972_2875D47A 
X-CRM114-Status: GOOD (  38.60  )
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
X-Spam-Status: No, score=-17.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Nov 14, 2026 at 10:09=E2=80=AFAM Tomas Paukrt <tomaspaukrt@email.cz=
> wrote:
>
> The ath10k core starts the firmware during the registration to read the
> capabilities and again whenever the interface is brought up. A QCA9377
> USB target cannot do that. The running firmware does not accept BMI
> commands and only a cold reset brings the target back to the boot
> loader, but the reset makes it leave the bus and enumerate again as a
> new device. A warm reset keeps it on the bus, but the OTP program hangs
> when it is executed again.
>
> Add start_once to struct ath10k_bus_params. The firmware started during
> the registration is then kept running until the device is unregistered.
> It is not suspended before it is stopped, because a suspended target
> ignores the reset.
>
> Set start_once for USB and reset the target in power_down. Wait for the
> disconnect, otherwise a driver loaded right after the unload binds to
> the stale device and fails to probe it. As the firmware cannot be
> restarted in place, reset the target also on a firmware crash and when
> the interface fails to start, and let the device be probed again. The
> same applies to a failure during the registration. Refuse the UTF mode
> for the same reason and reset the target on shutdown, so that the
> firmware does not keep running across a reboot.
>
> Tested-on: QCA9377 hw1.1 USB 0.0.0.111
> Signed-off-by: Tomas Paukrt <tomaspaukrt@email.cz>
> ---
>  drivers/net/wireless/ath/ath10k/core.c     | 35 +++++++++++++-
>  drivers/net/wireless/ath/ath10k/core.h     |  5 ++
>  drivers/net/wireless/ath/ath10k/hw.h       |  1 +
>  drivers/net/wireless/ath/ath10k/mac.c      | 12 +++--
>  drivers/net/wireless/ath/ath10k/testmode.c |  6 +++
>  drivers/net/wireless/ath/ath10k/usb.c      | 55 ++++++++++++++++++++++
>  drivers/net/wireless/ath/ath10k/usb.h      |  1 +
>  7 files changed, 111 insertions(+), 4 deletions(-)
>
> diff --git a/drivers/net/wireless/ath/ath10k/core.c b/drivers/net/wireles=
s/ath/ath10k/core.c
> index 7c2939cbde5f..0741b7ee073c 100644
> --- a/drivers/net/wireless/ath/ath10k/core.c
> +++ b/drivers/net/wireless/ath/ath10k/core.c
> @@ -2603,6 +2603,12 @@ static void ath10k_core_restart(struct work_struct=
 *work)
>
>         switch (ar->state) {
>         case ATH10K_STATE_ON:
> +               if (ar->bus_param.start_once) {

I would prefer an explicit ath10k_is_usb_bus(ar) helper instead. This
would also avoid adding yet another parameter to struct
ath10k_bus_params for something which is really only useful for usb.

> +                       ar->state =3D ATH10K_STATE_WEDGED;
> +                       ath10k_warn(ar, "firmware cannot be restarted, re=
setting the target\n");
> +                       ath10k_hif_power_down(ar);
> +                       break;
> +               }
>                 ar->state =3D ATH10K_STATE_RESTARTING;
>                 ath10k_halt(ar);
>                 ath10k_scan_finish(ar);
> @@ -2982,6 +2988,10 @@ int ath10k_core_start(struct ath10k *ar, enum ath1=
0k_firmware_mode mode,
>
>         lockdep_assert_held(&ar->conf_mutex);
>
> +       /* the firmware started during the registration is still running =
*/
> +       if (ar->bus_param.start_once && ar->state !=3D ATH10K_STATE_OFF)
> +               return 0;
> +
>         clear_bit(ATH10K_FLAG_CRASH_FLUSH, &ar->dev_flags);
>
>         ar->running_fw =3D fw;
> @@ -3333,7 +3343,8 @@ void ath10k_core_stop(struct ath10k *ar)
>
>         /* try to suspend target */
>         if (ar->state !=3D ATH10K_STATE_RESTARTING &&
> -           ar->state !=3D ATH10K_STATE_UTF)
> +           ar->state !=3D ATH10K_STATE_UTF &&
> +           !ar->bus_param.start_once)
>                 ath10k_wait_for_suspend(ar, WMI_PDEV_SUSPEND_AND_DISABLE_=
INTR);
>
>         ath10k_hif_stop(ar);
> @@ -3345,6 +3356,18 @@ void ath10k_core_stop(struct ath10k *ar)
>  }
>  EXPORT_SYMBOL(ath10k_core_stop);
>
> +static void ath10k_core_stop_once(struct ath10k *ar)
> +{
> +       if (!ar->bus_param.start_once)
> +               return;
> +
> +       mutex_lock(&ar->conf_mutex);
> +       ath10k_core_stop(ar);
> +       mutex_unlock(&ar->conf_mutex);
> +
> +       ath10k_hif_power_down(ar);
> +}
> +
>  /* mac80211 manages fw/hw initialization through start/stop hooks. Howev=
er in
>   * order to know what hw capabilities should be advertised to mac80211 i=
t is
>   * necessary to load the firmware (and tear it down immediately since st=
art
> @@ -3479,6 +3502,13 @@ static int ath10k_core_probe_fw(struct ath10k *ar)
>         }
>
>         ath10k_debug_print_boot_info(ar);
> +
> +       /* keep the firmware running if it cannot be started a second tim=
e */
> +       if (ar->bus_param.start_once) {
> +               mutex_unlock(&ar->conf_mutex);
> +               return 0;
> +       }
> +
>         ath10k_core_stop(ar);
>
>         mutex_unlock(&ar->conf_mutex);
> @@ -3564,6 +3594,7 @@ static void ath10k_core_register_work(struct work_s=
truct *work)
>  err_unregister_mac:
>         ath10k_mac_unregister(ar);
>  err_release_fw:
> +       ath10k_core_stop_once(ar);
>         ath10k_core_free_firmware_files(ar);
>  err:
>         /* TODO: It's probably a good idea to release device from the dri=
ver
> @@ -3605,6 +3636,8 @@ void ath10k_core_unregister(struct ath10k *ar)
>          */
>         ath10k_mac_unregister(ar);
>
> +       ath10k_core_stop_once(ar);

It's not entirely clear why we need this here, maybe a small comment
would be helpful.

> +
>         ath10k_testmode_destroy(ar);
>
>         ath10k_core_free_firmware_files(ar);
> diff --git a/drivers/net/wireless/ath/ath10k/core.h b/drivers/net/wireles=
s/ath/ath10k/core.h
> index dfee432615eb..7a09244bb3f2 100644
> --- a/drivers/net/wireless/ath/ath10k/core.h
> +++ b/drivers/net/wireless/ath/ath10k/core.h
> @@ -1006,6 +1006,11 @@ struct ath10k_bus_params {
>         enum ath10k_dev_type dev_type;
>         bool link_can_suspend;
>         bool hl_msdu_ids;
> +
> +       /* The target cannot be reset without leaving the bus, so the fir=
mware
> +        * is kept running from the registration to the unregistration.
> +        */
> +       bool start_once;
>  };
>
>  struct ath10k {
> diff --git a/drivers/net/wireless/ath/ath10k/hw.h b/drivers/net/wireless/=
ath/ath10k/hw.h
> index cd468b24bd33..6196a11b77d1 100644
> --- a/drivers/net/wireless/ath/ath10k/hw.h
> +++ b/drivers/net/wireless/ath/ath10k/hw.h
> @@ -900,6 +900,7 @@ ath10k_is_rssi_enable(struct ath10k_hw_params *hw,
>  #define SOC_RESET_CONTROL_SI0_RST_MASK         ar->regs->soc_reset_contr=
ol_si0_rst_mask
>  #define SOC_RESET_CONTROL_CE_RST_MASK          ar->regs->soc_reset_contr=
ol_ce_rst_mask
>  #define SOC_RESET_CONTROL_CPU_WARM_RST_MASK    0x00000040
> +#define SOC_RESET_CONTROL_COLD_RST_MASK                0x00000100
>  #define SOC_CPU_CLOCK_OFFSET                   0x00000020
>  #define SOC_CPU_CLOCK_STANDARD_LSB             0
>  #define SOC_CPU_CLOCK_STANDARD_MASK            0x00000003
> diff --git a/drivers/net/wireless/ath/ath10k/mac.c b/drivers/net/wireless=
/ath/ath10k/mac.c
> index 8e604697d6c2..65452eb258b5 100644
> --- a/drivers/net/wireless/ath/ath10k/mac.c
> +++ b/drivers/net/wireless/ath/ath10k/mac.c
> @@ -4819,8 +4819,12 @@ void ath10k_halt(struct ath10k *ar)
>         ath10k_scan_finish(ar);
>         ath10k_peer_cleanup_all(ar);
>         ath10k_stop_radar_confirmation(ar);
> -       ath10k_core_stop(ar);
> -       ath10k_hif_power_down(ar);
> +
> +       /* stop the firmware unless it can be started only once */
> +       if (!ar->bus_param.start_once) {
> +               ath10k_core_stop(ar);
> +               ath10k_hif_power_down(ar);
> +       }
>
>         spin_lock_bh(&ar->data_lock);
>         list_for_each_entry(arvif, &ar->arvifs, list)
> @@ -5381,7 +5385,9 @@ static int ath10k_start(struct ieee80211_hw *hw)
>         return 0;
>
>  err_core_stop:
> -       ath10k_core_stop(ar);
> +       /* stop the firmware unless it can be started only once */
> +       if (!ar->bus_param.start_once)
> +               ath10k_core_stop(ar);
>
>  err_power_down:
>         ath10k_hif_power_down(ar);
> diff --git a/drivers/net/wireless/ath/ath10k/testmode.c b/drivers/net/wir=
eless/ath/ath10k/testmode.c
> index 282ae6e20c8e..10ebf3c1ccbd 100644
> --- a/drivers/net/wireless/ath/ath10k/testmode.c
> +++ b/drivers/net/wireless/ath/ath10k/testmode.c
> @@ -353,6 +353,12 @@ static int ath10k_tm_cmd_utf_start(struct ath10k *ar=
, struct nlattr *tb[])
>                 goto err;
>         }
>
> +       /* the running firmware cannot be replaced by the UTF firmware */
> +       if (ar->bus_param.start_once) {
> +               ret =3D -EOPNOTSUPP;
> +               goto err;
> +       }
> +
>         if (WARN_ON(ar->testmode.utf_mode_fw.fw_file.firmware !=3D NULL))=
 {
>                 /* utf image is already downloaded, it shouldn't be */
>                 ret =3D -EEXIST;
> diff --git a/drivers/net/wireless/ath/ath10k/usb.c b/drivers/net/wireless=
/ath/ath10k/usb.c
> index c1ba30a1437d..71de38111c5e 100644
> --- a/drivers/net/wireless/ath/ath10k/usb.c
> +++ b/drivers/net/wireless/ath/ath10k/usb.c
> @@ -707,9 +707,46 @@ static int ath10k_usb_hif_power_up(struct ath10k *ar=
,
>         return 0;
>  }
>
> +/* The running firmware does not accept BMI commands, so the target has =
to
> + * be cold reset before it can be probed again. The reset makes it leave
> + * the bus and enumerate as a new device.
> + */
> +static void ath10k_usb_reset_target(struct ath10k *ar, bool wait)
> +{
> +       struct ath10k_usb *ar_usb =3D ath10k_usb_priv(ar);
> +       __le32 val =3D cpu_to_le32(SOC_RESET_CONTROL_COLD_RST_MASK);
> +       unsigned long timeout;
> +       int ret;
> +
> +       if (!ar->bmi.done_sent || ar_usb->udev->state =3D=3D USB_STATE_NO=
TATTACHED)
> +               return;
> +
> +       ret =3D ath10k_usb_hif_diag_write(ar, RTC_SOC_BASE_ADDRESS +
> +                                       SOC_RESET_CONTROL_ADDRESS,
> +                                       &val, sizeof(val));
> +       if (ret) {
> +               ath10k_warn(ar, "failed to reset the target: %d\n", ret);
> +               return;
> +       }
> +
> +       if (!wait)
> +               return;
> +
> +       /* wait for the disconnect, the stale device must not be probed a=
gain */
> +       timeout =3D jiffies + msecs_to_jiffies(ATH10K_USB_RESET_TIMEOUT_M=
S);
> +       while (ar_usb->udev->state !=3D USB_STATE_NOTATTACHED) {
> +               if (time_after(jiffies, timeout)) {
> +                       ath10k_warn(ar, "target did not leave the bus aft=
er the reset\n");
> +                       return;
> +               }
> +               msleep(20);
> +       }
> +}
> +
>  static void ath10k_usb_hif_power_down(struct ath10k *ar)
>  {
>         ath10k_usb_flush_all(ar);
> +       ath10k_usb_reset_target(ar, true);
>  }
>
>  #ifdef CONFIG_PM
> @@ -1037,6 +1074,7 @@ static int ath10k_usb_probe(struct usb_interface *i=
nterface,
>         /* TODO: don't know yet how to get chip_id with USB */
>         bus_params.chip_id =3D 0;
>         bus_params.hl_msdu_ids =3D true;
> +       bus_params.start_once =3D true;
>         ret =3D ath10k_core_register(ar, &bus_params);
>         if (ret) {
>                 ath10k_warn(ar, "failed to register driver core: %d\n", r=
et);
> @@ -1071,6 +1109,22 @@ static void ath10k_usb_disconnect(struct usb_inter=
face *interface)
>         ath10k_core_destroy(ar_usb->ar);
>  }
>
> +static void ath10k_usb_shutdown(struct usb_interface *interface)
> +{
> +       struct ath10k_usb *ar_usb =3D usb_get_intfdata(interface);
> +       struct ath10k *ar;
> +
> +       if (!ar_usb)
> +               return;
> +
> +       ar =3D ar_usb->ar;
> +
> +       /* a firmware left running would fail the probe after the reboot =
*/
> +       mutex_lock(&ar->conf_mutex);
> +       ath10k_usb_reset_target(ar, false);
> +       mutex_unlock(&ar->conf_mutex);
> +}
> +
>  #ifdef CONFIG_PM
>
>  static int ath10k_usb_pm_suspend(struct usb_interface *interface,
> @@ -1114,6 +1168,7 @@ static struct usb_driver ath10k_usb_driver =3D {
>         .suspend =3D ath10k_usb_pm_suspend,
>         .resume =3D ath10k_usb_pm_resume,
>         .disconnect =3D ath10k_usb_disconnect,
> +       .shutdown =3D ath10k_usb_shutdown,
>         .id_table =3D ath10k_usb_ids,
>         .supports_autosuspend =3D true,
>         .soft_unbind =3D 1,
> diff --git a/drivers/net/wireless/ath/ath10k/usb.h b/drivers/net/wireless=
/ath/ath10k/usb.h
> index 517afbd73764..47ed1bad81a6 100644
> --- a/drivers/net/wireless/ath/ath10k/usb.h
> +++ b/drivers/net/wireless/ath/ath10k/usb.h
> @@ -13,6 +13,7 @@
>  #define TX_URB_COUNT               32
>  #define RX_URB_COUNT               32
>  #define ATH10K_USB_RX_BUFFER_SIZE  4096
> +#define ATH10K_USB_RESET_TIMEOUT_MS 3000
>
>  #define ATH10K_USB_PIPE_INVALID ATH10K_USB_PIPE_MAX
>
> --
> 2.43.0
>
>

