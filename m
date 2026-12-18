Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7544606A682
	for <ath10k@archiver.kernel.org>; Fri, 18 Dec 2026 16:59:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=srzdf45v;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y3JtNGWI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J9yWByPP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=dqyaCCO+8gRcoxXzayPHe56+Jg34BhdN0QAjj1ZJjQI=; b=srzdf45vOMo+W1
	F80IXDkG5fU8w4CX1gfylom6Dib1c3zGxHlnFx93hMp8ufXl5VVyZK0k+pn8liRufra9ocuoQaP16
	E7nYtGDgT4ArtoSdwpk2Mm9/TY+IlLy4Gdy+6NSEdj41Dxv4fI9QtyBtyvQo3z2xPidg590Ei/knv
	GlHEFrPeMEbIOmmuAS/uanHYhKmvKc/aIylh42Cn/Zs6WJUovGSQDWTSESf862QE1BOrh27weezoc
	iyaXDtKjkkUlgYMEQBKwJSQyGHAZsTtAZTm6O8Rq0c+F4AyLPiJznOP7fQGS9BDagsv00WTCV2v07
	cetn2UKkznqbS646vt2A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xebIz-00000003ER3-3TcL;
	Fri, 18 Dec 2026 16:59:41 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xebIw-00000003EQc-1tsr
	for ath10k@lists.infradead.org;
	Fri, 18 Dec 2026 16:59:40 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIFtrnt3018443
	for <ath10k@lists.infradead.org>; Fri, 18 Dec 2026 16:59:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	dqyaCCO+8gRcoxXzayPHe56+Jg34BhdN0QAjj1ZJjQI=; b=Y3JtNGWIjbB8Ipcr
	S6RfbSEThYLBA8Z9e30ilMyzaNqCQrcLj0H6noECFEgFZoRonUK65dt3gUr9ijha
	PhEexXTKFFsoi2kl4gzznAdE9nHT3AWiNyo9Eiq5Q/R6zaQeKT4kHchvaqjK9De1
	RKybt1QCAWZT/BOtYL+QJQ0vz7maWLa14QSSEb4cHg2JmlTKUIrNBH3IIfHCPlNX
	dXgGO8csUaz8lr+SRUd1Sfj2XTPkr36WVptl0FNebY/6xRBQFjxzLA5FIaJlXyUT
	b9OOfqfFfWjMCHWPXMzSY1FjcAi6AUr/iR94VEyf/EzVYCxylSmhR/f9gYGgRk+f
	9YU1/g==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmt4a3my8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath10k@lists.infradead.org>; Fri, 18 Dec 2026 16:59:37 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94c91069873so453708685a.2
        for <ath10k@lists.infradead.org>; Fri, 18 Dec 2026 08:59:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797613177; cv=none;
        d=google.com; s=arc-20260327;
        b=JaVYmTb5HXBKxuYYZdT1c8pX7Il6kvZ+zWmHDNC/qkWMtplK08CZ0iVqT5fDxlMdOo
         XXu7AxaxkbmeLeQj6SUgnD928zWnOuSAi+APuyXzV8c5gL9AURhxesKzlIsOrLN05o3q
         PkaWoGZ3Jl8lrsI+9Nn7fiIaq9lZeGiryYqTqeA7LAGsKTTP/WcHjM3XTZ0/UvKncQvH
         nDSzS8qePiHRTFn7IXLN+ZubkcAocCzScqFp1xRDIazJRmqOGv5qZki/F8riz31ghDAU
         yKwkSdwJc9OkTGRe3C/3blg1M+7c9AT4wAWvv74/bl6Y+xkkvZqOrq39zyuP9DY/t5vv
         rGDg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=dqyaCCO+8gRcoxXzayPHe56+Jg34BhdN0QAjj1ZJjQI=;
        fh=XDRuA+BcE/wRaLB+I1qY3xQhZVuqYNcYrxUmd/MeWmk=;
        b=eKywOGXtGYOtjKEAYhZ565F5rpFE+LDKn2UEjTAfFNPBqfj5LTZnVWTS9FnsTO9Rfh
         Abuus62c6qKYOx1WK3v0bxWyYLvgwmOpN0STG9vO9LvpeH5jNHylBGSfPhS0XNn4ykUa
         IfzOOkgg5i1/aWMQI3UBbA3s/Iht7wqCJCUleq536TjB/7q2n5oKcvBmBMinUVyD5R9Y
         vi4jgC2ZbkmKsHnJ9IC17R26Xxv7H7qKZejmkKwS9u/7OU3gEqER/Z06Tfwtqp0SJl77
         dWYenjBgkgA6B89P76WAtI6jbyVgETY1cWu2bcG/z5y4xaeFsVdNYB7jSL+AtUg6XByD
         zlOA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797613177; x=1798217977; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dqyaCCO+8gRcoxXzayPHe56+Jg34BhdN0QAjj1ZJjQI=;
        b=J9yWByPPe5fWmxb62rkAouzRsmy0vIrdMa4Jr2VHapuvAr2wsxCFvu0fkJl9IUJ68B
         yQawSYMG8W3LHye9hj7mQmqViIPNkI1IbF+JLNUfvXm5ECAy1YvSKVZwmITO1fqMlJ+K
         7SJoXUv7zlq3BZxUzu6Gjt0DL8ortgOoyBmY++wsjGgMn83WRbP2dPKujGpNiG9+i5t2
         JFAogfmOP5WGslxt2i2yGd5Z4b0iXrENCbyfmHKhztqtqcIkOQMfB7nR7TdxGV/nLWU5
         xSvhxes4CxlHv70DEQAmj0PpxXa04BmiZkLTAVfDDfnu+eCNx58kCoISY82FcOBpVjya
         eiXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797613177; x=1798217977;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dqyaCCO+8gRcoxXzayPHe56+Jg34BhdN0QAjj1ZJjQI=;
        b=cfPDRYkP6Y1kjEtIMJu8ulK0Uua8FUpq8+UAcrac9/LelCfsQxqu0EWxoqNxxgOPBn
         MO13Z1ZCCF2PMO3vMbFzUUegRCO4O3kWpRrbZtCbCtHJArSJDQXlI0gtHg1Xp87EAUuH
         R5AOHr7WKJ5itZnownNWlwdBIIed15O2W8XFTxDmRhMDyyP3K3+Gdok2RTpySrtnK+FT
         0wxneGOHgy6F9EcaS4rGXQLUkYpkU7O/udLH4iDyPehwieShq+0UN4JzpdGRE9seG6dD
         ocMwJd3+AdywH3uctS/xMh8gXyyGQsIUlYrk0VOwri5vEOkF5j465ZFtIAJ5NYC4OTb1
         TAAA==
X-Forwarded-Encrypted: i=1; AL+hErHILPVmEkYpbbQaL5/9rYvqYgyJxcAklE/X07VqPe+WEulYXacV+LZo86ZzW1KuaFqIhaK2szw=@lists.infradead.org
X-Gm-Message-State: AB4q+uHEaoWp4d/Y8KYsEoRof3N2haycLSxfOLjKMBcQ44O8lm7ooVUE
	wQMA3LiZM0Yz1AzDA5V/ZHxHpqPNhN+oEHE2fYfvgpavbmOskZITgqAcsUVMr3/Nl4dsrvt+NFi
	DVCu8H43KRRYLHIB8Fu+u/PxGe0tUWnTlnf/pjZVEHfxpYysg0P+bGmWMlnLZeEO7v3SL9KrdFg
	T/jS9eJFgOpmUxtWBk4vTXP7pLxCKdLtL1AVDCQbI=
X-Gm-Gg: AZFdTZcwAz71O6+dQ+s9xJv0WQSVzLvjK9ycXj0IFUkML3s/SA6IBeSza0ii3LPbJNc
	0VosZFAB5Jq2l6D1pSSXQVWxqdaDY7mm+M6E8rzsokdVNuMnag/INQAqXqGQq0F/ZNR8zE6YzaO
	OfrDUDISJNgdMjv6Or6igdChT1Foe09bvNlvglI2ZMJaV57KZ22EaZCv6hmN1Oiksf5BwtOwFsq
	mzu6s7FU4nZafd15FaV5Tod4IzE9CabsitEw1C6x+3wcLPER/ENEXdT8cSBOffN8raYXrWi0y2B
	jZd2T+xNoTaVDo7ulmBxudogfHdiriPOI5qjTcw=
X-Received: by 2002:a05:620a:3f82:b0:949:6ec7:68e2 with SMTP id af79cd13be357-9504f23059amr399575685a.79.1797613176634;
        Fri, 18 Dec 2026 08:59:36 -0800 (PST)
X-Received: by 2002:a05:620a:3f82:b0:949:6ec7:68e2 with SMTP id
 af79cd13be357-9504f23059amr399572985a.79.1797613176083; Fri, 18 Dec 2026
 08:59:36 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261215204826.32040-1-tomaspaukrt@email.cz> <20261215204826.32040-4-tomaspaukrt@email.cz>
In-Reply-To: <20261215204826.32040-4-tomaspaukrt@email.cz>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 17:59:24 +0100
X-Gm-Features: Aa3M54pgBI_Gu23pUIgQSXOz-FNcxhF-MQY0FpHoG7Cjy8j9R3IC6Fcvp_AjoFA
Message-ID: <CAFEp6-3DL=OH+=_DrfOZrvKSq6VK852Lr_ep3bJVkkB7fHNTpw@mail.gmail.com>
Subject: Re: [PATCH ath-next v2 3/5] wifi: ath10k: usb: start the firmware
 only once
To: Tomas Paukrt <tomaspaukrt@email.cz>
Cc: jjohnson@kernel.org, linux-wireless@vger.kernel.org,
        ath10k@lists.infradead.org, a.bondar@8devices.com, felix@kaechele.ca,
        david@ixit.cz
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=Kf9HIgYD c=1 sm=1 tr=0 ts=6b256679 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8 a=JozA7WEfs8kbSnDcLJ8A:9
 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA2NyBTYWx0ZWRfX7ZdhQ4CHZ6tY
 98qIw2eyH0yYio470cNQYocAX6vsU22r3nCdYIrt6DbxN5WP6Xms7QQMcmIXFiLnjqvJxINs2bJ
 ebCeHT/mpk0gfCOKXpCl/1NQL/1BfHWoGGAy4FTQaZ0FtiNXC8qmRtvxL23YwZ8rSW1viEX6PAV
 UXRMsB24Zgg3k3r32eqLjUIU3BZTfPGqozlCp7c1/K8DliJrjEc+rvXYJKj3qqso26ZaFyOs3Dc
 AP0DdV9qYhw3zh68Pcj2kQWwo1YHkKbKUOOy813kwMY2K71ySAEF4/UkMpz8eLI6cuyeC6g862U
 hDnbN+MAoiCDypygouBH4sGKZfJc06pI3OeTe+p6RGOwJ+Sb0k/u3SDnBZq6Wc2tHWGvWGnp6IP
 LEcdptoXHnSGX1JoMzPr716crVYAi93iLrlAV4bY7AXoK0iUQxi4mXSN58OzzeuZzKjmyp6QM0n
 +WntXl56szDLf+inK4A==
X-Proofpoint-ORIG-GUID: N8j8C-Aq364oyOvA6qUgvfz68RAxwVFJ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA2NyBTYWx0ZWRfX/Yl55KeHPY7f
 CHoXWS3XnaXbjg/4YcdKS9yO9Nk4LuBKFWusksFYA7UNQM41fPg3+arOtTIkkC0fdPoKeCd/Q52
 b4h9OHTYZmm2tq/btQ7y/FPxqMmc9JI=
X-Proofpoint-GUID: N8j8C-Aq364oyOvA6qUgvfz68RAxwVFJ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 adultscore=0 lowpriorityscore=0 phishscore=0 spamscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180067
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_085939_031893_3DFB9AB9 
X-CRM114-Status: GOOD (  36.16  )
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 9:50=E2=80=AFPM Tomas Paukrt <tomaspaukrt@email.cz>=
 wrote:
>
> The ath10k core starts the firmware during the registration to read the
> capabilities and again whenever the interface is brought up. A QCA9377
> USB target cannot do that. The running firmware does not accept BMI
> commands and only a cold reset brings the target back to the boot
> loader, but the reset makes it leave the bus and enumerate again as a
> new device. A warm reset keeps it on the bus, but the OTP program hangs
> when it is executed again.
>
> Keep the firmware of USB devices running from the registration until
> the device is unregistered. It is not suspended before it is stopped,
> because a suspended target ignores the reset.
>
> Reset the target in power_down and wait for the disconnect, otherwise a
> driver loaded right after the unload binds to the stale device and fails
> to probe it. As the firmware cannot be restarted in place, reset the
> target also on a firmware crash and when the interface fails to start,
> and let the device be probed again. The same applies to a failure during
> the registration. Refuse the UTF mode for the same reason and reset the
> target on shutdown, so that the firmware does not keep running across a
> reboot.
>
> Tested-on: QCA9377 hw1.1 USB 0.0.0.111
> Signed-off-by: Tomas Paukrt <tomaspaukrt@email.cz>

Reviewed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>

> ---
>  drivers/net/wireless/ath/ath10k/core.c     | 36 ++++++++++++++-
>  drivers/net/wireless/ath/ath10k/core.h     |  8 ++++
>  drivers/net/wireless/ath/ath10k/hw.h       |  1 +
>  drivers/net/wireless/ath/ath10k/mac.c      | 12 +++--
>  drivers/net/wireless/ath/ath10k/testmode.c |  6 +++
>  drivers/net/wireless/ath/ath10k/usb.c      | 54 ++++++++++++++++++++++
>  drivers/net/wireless/ath/ath10k/usb.h      |  1 +
>  7 files changed, 114 insertions(+), 4 deletions(-)
>
> diff --git a/drivers/net/wireless/ath/ath10k/core.c b/drivers/net/wireles=
s/ath/ath10k/core.c
> index 25dbb418f49d..20dfc23ac91a 100644
> --- a/drivers/net/wireless/ath/ath10k/core.c
> +++ b/drivers/net/wireless/ath/ath10k/core.c
> @@ -2628,6 +2628,12 @@ static void ath10k_core_restart(struct work_struct=
 *work)
>
>         switch (ar->state) {
>         case ATH10K_STATE_ON:
> +               if (ath10k_is_usb_bus(ar)) {
> +                       ar->state =3D ATH10K_STATE_WEDGED;
> +                       ath10k_warn(ar, "firmware cannot be restarted, re=
setting the target\n");
> +                       ath10k_hif_power_down(ar);
> +                       break;
> +               }
>                 ar->state =3D ATH10K_STATE_RESTARTING;
>                 ath10k_halt(ar);
>                 ath10k_scan_finish(ar);
> @@ -3007,6 +3013,10 @@ int ath10k_core_start(struct ath10k *ar, enum ath1=
0k_firmware_mode mode,
>
>         lockdep_assert_held(&ar->conf_mutex);
>
> +       /* the firmware started during the registration is still running =
*/
> +       if (ath10k_is_usb_bus(ar) && ar->state !=3D ATH10K_STATE_OFF)
> +               return 0;
> +
>         clear_bit(ATH10K_FLAG_CRASH_FLUSH, &ar->dev_flags);
>
>         ar->running_fw =3D fw;
> @@ -3358,7 +3368,8 @@ void ath10k_core_stop(struct ath10k *ar)
>
>         /* try to suspend target */
>         if (ar->state !=3D ATH10K_STATE_RESTARTING &&
> -           ar->state !=3D ATH10K_STATE_UTF)
> +           ar->state !=3D ATH10K_STATE_UTF &&
> +           !ath10k_is_usb_bus(ar))
>                 ath10k_wait_for_suspend(ar, WMI_PDEV_SUSPEND_AND_DISABLE_=
INTR);
>
>         ath10k_hif_stop(ar);
> @@ -3370,6 +3381,18 @@ void ath10k_core_stop(struct ath10k *ar)
>  }
>  EXPORT_SYMBOL(ath10k_core_stop);
>
> +static void ath10k_core_stop_once(struct ath10k *ar)
> +{
> +       if (!ath10k_is_usb_bus(ar))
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
> @@ -3504,6 +3527,13 @@ static int ath10k_core_probe_fw(struct ath10k *ar)
>         }
>
>         ath10k_debug_print_boot_info(ar);
> +
> +       /* keep the firmware running if it cannot be started a second tim=
e */
> +       if (ath10k_is_usb_bus(ar)) {
> +               mutex_unlock(&ar->conf_mutex);
> +               return 0;
> +       }
> +
>         ath10k_core_stop(ar);
>
>         mutex_unlock(&ar->conf_mutex);
> @@ -3589,6 +3619,7 @@ static void ath10k_core_register_work(struct work_s=
truct *work)
>  err_unregister_mac:
>         ath10k_mac_unregister(ar);
>  err_release_fw:
> +       ath10k_core_stop_once(ar);
>         ath10k_core_free_firmware_files(ar);
>  err:
>         /* TODO: It's probably a good idea to release device from the dri=
ver
> @@ -3630,6 +3661,9 @@ void ath10k_core_unregister(struct ath10k *ar)
>          */
>         ath10k_mac_unregister(ar);
>
> +       /* stop the firmware kept running since the registration */
> +       ath10k_core_stop_once(ar);
> +
>         ath10k_testmode_destroy(ar);
>
>         ath10k_core_free_firmware_files(ar);
> diff --git a/drivers/net/wireless/ath/ath10k/core.h b/drivers/net/wireles=
s/ath/ath10k/core.h
> index 1d325b4e4203..eeb7309ee05c 100644
> --- a/drivers/net/wireless/ath/ath10k/core.h
> +++ b/drivers/net/wireless/ath/ath10k/core.h
> @@ -1337,6 +1337,14 @@ static inline bool ath10k_peer_stats_enabled(struc=
t ath10k *ar)
>         return false;
>  }
>
> +/* The USB target cannot be reset without leaving the bus, so the firmwa=
re
> + * is kept running from the registration to the unregistration.
> + */
> +static inline bool ath10k_is_usb_bus(struct ath10k *ar)
> +{
> +       return ar->hif.bus =3D=3D ATH10K_BUS_USB;
> +}
> +
>  extern unsigned int ath10k_frame_mode;
>  extern unsigned long ath10k_coredump_mask;
>
> diff --git a/drivers/net/wireless/ath/ath10k/hw.h b/drivers/net/wireless/=
ath/ath10k/hw.h
> index 91adb8bcdfa5..c6cdc7dc3bca 100644
> --- a/drivers/net/wireless/ath/ath10k/hw.h
> +++ b/drivers/net/wireless/ath/ath10k/hw.h
> @@ -898,6 +898,7 @@ ath10k_is_rssi_enable(struct ath10k_hw_params *hw,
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
> index 9501aa15fcea..a6ad308333ed 100644
> --- a/drivers/net/wireless/ath/ath10k/mac.c
> +++ b/drivers/net/wireless/ath/ath10k/mac.c
> @@ -4817,8 +4817,12 @@ void ath10k_halt(struct ath10k *ar)
>         ath10k_scan_finish(ar);
>         ath10k_peer_cleanup_all(ar);
>         ath10k_stop_radar_confirmation(ar);
> -       ath10k_core_stop(ar);
> -       ath10k_hif_power_down(ar);
> +
> +       /* stop the firmware unless it can be started only once */
> +       if (!ath10k_is_usb_bus(ar)) {
> +               ath10k_core_stop(ar);
> +               ath10k_hif_power_down(ar);
> +       }
>
>         spin_lock_bh(&ar->data_lock);
>         list_for_each_entry(arvif, &ar->arvifs, list)
> @@ -5379,7 +5383,9 @@ static int ath10k_start(struct ieee80211_hw *hw)
>         return 0;
>
>  err_core_stop:
> -       ath10k_core_stop(ar);
> +       /* stop the firmware unless it can be started only once */
> +       if (!ath10k_is_usb_bus(ar))
> +               ath10k_core_stop(ar);
>
>  err_power_down:
>         ath10k_hif_power_down(ar);
> diff --git a/drivers/net/wireless/ath/ath10k/testmode.c b/drivers/net/wir=
eless/ath/ath10k/testmode.c
> index 282ae6e20c8e..48d0ef43ecc3 100644
> --- a/drivers/net/wireless/ath/ath10k/testmode.c
> +++ b/drivers/net/wireless/ath/ath10k/testmode.c
> @@ -353,6 +353,12 @@ static int ath10k_tm_cmd_utf_start(struct ath10k *ar=
, struct nlattr *tb[])
>                 goto err;
>         }
>
> +       /* the running firmware cannot be replaced by the UTF firmware */
> +       if (ath10k_is_usb_bus(ar)) {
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
> index c1ba30a1437d..45807498c433 100644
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
> @@ -1071,6 +1108,22 @@ static void ath10k_usb_disconnect(struct usb_inter=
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
> @@ -1114,6 +1167,7 @@ static struct usb_driver ath10k_usb_driver =3D {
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

