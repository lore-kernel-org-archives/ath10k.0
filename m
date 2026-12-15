Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF518606A699
	for <ath10k@archiver.kernel.org>; Tue, 15 Dec 2026 14:20:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hR4Y/NWT;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bJelh8bC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XNXhCSeU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=JFc/f6NGxT5Z7dSc0LCeGMQrolebl0dv9fhE/xEkffQ=; b=hR4Y/NWTaTBoCl
	AlByNPhH4FZ2s732G0ybGLjd6d+Uy/vhSXciVQ20wAftrwRtnedfzsZCwT0xy+VOlgsp5iRW79RFi
	Ih8EvT6XGw+9bMmVRCE8q0D7+m9xKPxE+ZfDkXcn4sfaBjFWmMHeBC+l3isz70dmuZPzmmJlWzg5V
	01NFttXE4eDFiaOJRaLyPonlewE8No9AH+vSjRwLnqsD1gvoiZMcAXHKcFKk5bFX4ICANukF9rAA5
	7HyHiwNCHKNztE4/GF7lvW9QZ1tF17Lx46kKYglRrtRSa4pNkZ3wyM1E9doByfeHC7cEvkROdaQ4I
	/7lAW9mSkvakpR2GT7kQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdTOC-0000000ApDC-2kRc;
	Tue, 15 Dec 2026 14:20:24 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdTOA-0000000ApCQ-0Ctg
	for ath10k@lists.infradead.org;
	Tue, 15 Dec 2026 14:20:23 +0000
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1S9H351307
	for <ath10k@lists.infradead.org>; Tue, 15 Dec 2026 14:20:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	JFc/f6NGxT5Z7dSc0LCeGMQrolebl0dv9fhE/xEkffQ=; b=bJelh8bCO9qW0uxq
	jP2BMPFlNGZgcKhPKyK66ISzGAbVuDQc7e/i3aqbjfk3pjYOUiI2o/neOOfCRTCP
	Z+kIPMzNdvC+kMWugXt9DT0suTqVgF6x75YJa3OSLvn+V18fsmfXnJ4zQF0BTmZV
	ddChGcqxWCHFbbORgqIFzZMg26NzDKfsR43loBFTbDk5Ax0FOgObpQ4fRrvQCSUf
	0dJ30xhjddV+ZzijxrquDxiWp+esiCrqhYVsPxlKNg2hNbP97oAdWuJG1WeN1n/+
	x8esivOIfjmNLlpg9iNzcaNSC3QyMJgqoD2+u/bhMGWvNR7VnqYryIhp2743Y4Gk
	moIP/w==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr6gusmx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath10k@lists.infradead.org>; Tue, 15 Dec 2026 14:20:21 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-921dd762487so20577616d6.0
        for <ath10k@lists.infradead.org>; Tue, 15 Dec 2026 06:20:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797344420; cv=none;
        d=google.com; s=arc-20260327;
        b=iFWgYy9T+8c+UEx0nFOg+eLvjHuQiPEJ0lPCbu3alHotD8RfZi/brsIhp/XSOr2lIr
         Y3LcoT65kpRxk881qE8ZKfzCynN2nNJ42zkxXt2T3mBikG2qkSkgmfr5MeapwS2Jmhq7
         gdcSTr+fA79gusuIGTzZOSK0oDKIATWXbsVdH+8mLvYEMUveSdjNK/RwPNLH9dGm7CHt
         oD9Pv9+RpLeFsyeX2PZuC4jmUpL5TlzAqYrCS8r1SkM0Lus1+lYzlHGwlth05zWFjfE6
         X4e76xuoI4m+M9VDXNv3M3xx2judydRurhyvAnQSMfmYnD2ex9p2e/l8JJ96Ru2YQujb
         GVTw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=JFc/f6NGxT5Z7dSc0LCeGMQrolebl0dv9fhE/xEkffQ=;
        fh=539lyJdI1ziO5PSJ/3h4RtiHIvlGoBnla6B4GhOCV1Q=;
        b=PfC7gcvkbkKlEocYVTxZKaPH0JRhfiyjiNjJi9j8Ay9WoMG8eTBuE8cXULKvdeX4Pn
         nhW04DJ6VF/0ZvhzLyym7ONeE2Ii8hBRBSJ5IcGkNOilcFRJoe4R4i/6DjcnLm8pQMzL
         qdKFg7OQggTenbJKyN6ixVo35edzgnzbdqHFtLrPy4CuoGBNapbtsrYNYNwWbbBtBtej
         /tysCwY/va6c1lZ+Yn4CQt7TiDDZxx0smF3ESuXc8Et/fQh6HwURYy22YTgouPr1lkSS
         FsfPYBDc++r79WZgi2eRf3vaB5v77se2d7sT2hm8Eop7hS0T7AinoRp1zW7BcJ4qSohR
         3hzQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797344420; x=1797949220; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JFc/f6NGxT5Z7dSc0LCeGMQrolebl0dv9fhE/xEkffQ=;
        b=XNXhCSeU3/gB+7ThxFc183caxP1gx1b8G9r1fGSL7/zjfgFoKOrly1upDrqz+uUxLW
         SgekOWD5W7Nxn5GhCJa6KueI00C1wb4IWB5Bc+PEHwFyLnQ2nUPbCDQ7IITVNuRU1EcV
         HOLAvRrAW/DARrJ+aaSXczQ9Q2olGb0i7nBEp6Q8PzNMeUmg/xw5aDU0MsRjxulsmwT2
         BQlanOlAu8/FW8jzMJln0eShZvb9YMQtqPaWrRE/NOdG9c0v2LLywQDXe/xcRiZmaLc1
         3okNKieFUvOLXtDqrWP0EfUN6eV3nOt05K7IVjgm4wXU+nLCQQOUQUSRrI7dAQ1RHEKB
         s8MA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797344420; x=1797949220;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JFc/f6NGxT5Z7dSc0LCeGMQrolebl0dv9fhE/xEkffQ=;
        b=qfJgliZ1Ijp4+TFP9FnO6rI6/qzQxImMbxO+WZ3a3Zy7y+MJWU8MxUl4C7chALk+13
         c/SoGMxBasyA612HM7pICmd28FG+6lb65EtT2fxdxxkNzC/47ryTCV3jFDqpWyH5m4hs
         wvgQz9Bs5wIiTmBMMn0fUeHQ24pUxnLRLQbY5W0wPDpkOaf78dbqTd8ee/Pkqlo3r+IQ
         b2syvUmqEg2Wavo5+uFo3j8F3XgGVErNW3CMnU4XS85q/ObgS9daS+fpG79/lrfbuM1g
         WJ33MtiuCq5EeOH0kObPgLUuTMkr6q1tSctGQFw6BvcEecN3Z7JdId3xOpszHGZYiBYY
         bvjA==
X-Forwarded-Encrypted: i=1; AL+hErF6cz3flCyQZYQKJXVTjKlYITKblrpGhM5ZIC0Ps9PDFKC46gosX1cJW3YRHHAnyktrg5AkIhE=@lists.infradead.org
X-Gm-Message-State: AB4q+uEUgUnYD8M4tn7iGns8ynyJcNW6Joas+wTcl/jDC4AcRi4g8T6P
	FELiSdwcX1tVYTp22f+5dvLQOYhFkbuoup1gmiiXz1CyHutQbvNvoKp9UeAJLIW68iSkzJU2uEZ
	yz8E29mAwHPGZYJbZKCAyom78FMRlqIeERzlFwuT66Uq/9W8/L1PNetKhq/aZi2wOTMpRg/K8lK
	BHxezICQJPhZyNdxs6EZqz5XePeLi8HMdpCQHKoB+SDmBAGMymZeJc
X-Gm-Gg: AZFdTZejGX+VMHey4yxgNV8YegvvdOG89EeGlrMROwg637XeH09fwkRTrbXF/oZlcJe
	WuL1Tr1Ri8mdK5FRhvuxbaGbosrUOMemIr6oo75xhoZkVDc5Kegm9QrZ3rRFTMy/uI0mXTVmiHE
	XSQb+ufqeFJVxYcdUCUSpRl+hh4qWkPaF8xZYQksaJO76h+fiZvKAifOVcB7rLj0uwl2w75I+ER
	/eMcxdhJktCH3hPVGCwSqL+iD2e0X5K9f6HgZjsJ3MyuQx/+5ve21k43sLnoiqulJ1kjz+Dw8Kg
	Dvpnr/jb+glCoydXSLzDQ5pg
X-Received: by 2002:a05:620a:2888:b0:94c:8f72:5c3b with SMTP id af79cd13be357-94cae915370mr441287985a.26.1797344420243;
        Tue, 15 Dec 2026 06:20:20 -0800 (PST)
X-Received: by 2002:a05:620a:2888:b0:94c:8f72:5c3b with SMTP id
 af79cd13be357-94cae915370mr441280285a.26.1797344419622; Tue, 15 Dec 2026
 06:20:19 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261209133448.1144601-1-mick@yoxcu.de> <20261209133448.1144601-4-mick@yoxcu.de>
In-Reply-To: <20261209133448.1144601-4-mick@yoxcu.de>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 15:20:06 +0100
X-Gm-Features: Aa3M54ry6ZJ1suuba2dqwLSAK41IVlJgRQOIhni_7s6G8rPX2olCg8_Lv_WWkTo
Message-ID: <CAFEp6-1+OAsTMesu_EUXfqBHjzZG3wUvktqfPCVwVHEwuFiGog@mail.gmail.com>
Subject: Re: [PATCH v3 3/3] wifi: ath10k: report WoW wakeups to the PM core
To: Michael Auer <mick@yoxcu.de>
Cc: Jeff Johnson <jjohnson@kernel.org>, linux-wireless@vger.kernel.org,
        ath10k@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1NiBTYWx0ZWRfXzij8ncFO71d/
 ZX0w72E9J4N+VlaRiQbkgGzXGIqAHOB02hS38RcgYe0XgJ3yv3JUDlAmJlz7HWNVeVx+XeSi32k
 X0cLH5HijsTflsudafPXABJfzE851rQ=
X-Proofpoint-ORIG-GUID: yrx8_h77uoC7AVXV7aarv-G3tdSsz2G7
X-Proofpoint-GUID: yrx8_h77uoC7AVXV7aarv-G3tdSsz2G7
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1NiBTYWx0ZWRfX4m5q3cudeF1J
 4XY5GR69b8Zq3W+Q7Z/pCAvXk2KuR5HhEgGW84NSse1E2Gifs2ri4ssNVVHo+SrQZ1tzKUYd3Pb
 Cr32N+d8ygJayMPjam85N7brqb97DDiSl9lV4lDDxooGP2u+Y9fHvdPC0HSAQ6bnZTBsMxmgidB
 QBcIh0SQWdSU1TlJZ0ixMj/LVdLAH62vnPL9EP/Sr7Bm0cr9wbFFZyIGh7KaMP6ObktWaVixm/M
 IU2eVFZdf6Lmp6cTuN00VR08XlZQaFfDcL/wHFng/zpOmv8IlqDtNCsxFjbe0V9l+jd0d9ZXHLz
 T9+6FtW2WL/tMX2kKgVdKE7z6xlAkIP0RLbP9QQtyI1gnCCOtjHT/4f8PkpPBrudKDyzl8/aLnE
 WRCIWk7Tlp1kWg6gwQm00KNllzxR6BDW9HWJ/HH8vmwDJxHHGlqyrn9o5PVoBPBYW1XXEtJY8+b
 ojIasGHcViLhqdKYUqQ==
X-Authority-Analysis: v=2.4 cv=QsbLTlyd c=1 sm=1 tr=0 ts=6b214ca5 cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yOCtJkima9RkubShWh1s:22 a=IwHb7meqg8fBAX_03v4A:9 a=QEXdDO2ut3YA:10
 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 malwarescore=0 phishscore=0 bulkscore=0
 priorityscore=1501 spamscore=0 adultscore=0 impostorscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150056
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_062022_213978_4FBEB0A7 
X-CRM114-Status: GOOD (  27.57  )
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

Hi Michael,

On Wed, Dec 9, 2026 at 2:35=E2=80=AFPM Michael Auer <mick@yoxcu.de> wrote:
>
> ath10k does not report a WoW wakeup to the PM core, so the wakeup
> source of the device never counts it, and user space cannot tell a
> network wakeup from other resumes. Plasma's powerdevil, for example,
> checks the wakeup_count of each wakeup source after resume. It keeps
> the display off after a network wakeup and turns it on otherwise.
>
> Call pm_wakeup_event() when the firmware reports a wake reason other
> than WOW_REASON_UNSPECIFIED, which it uses when the host resumed for
> another reason. iwlwifi does the same since commit 06ae2ad413d2
> ("iwlwifi: mvm: report wakeup for wowlan").
>
> Report it before completing wow.wakeup_completed. Once the resume path
> continues, the system resume can finish and stop counting wakeup
> events before the report.
>
> On a OnePlus 6 the wakeup source of the WLAN device now counts WoW
> wakeups, and powerdevil keeps the display off for them.
>
> Tested-on: WCN3990 hw1.0 SNOC WLAN.HL.2.0.c8-00050-QCAHLSWMTPLZ-1
>
> Signed-off-by: Michael Auer <mick@yoxcu.de>
> ---
> v3: unchanged
> v2: report the wakeup before complete(), also on the parse error path
>
>  drivers/net/wireless/ath/ath10k/wmi.c | 13 ++++++++++---
>  1 file changed, 10 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/net/wireless/ath/ath10k/wmi.c b/drivers/net/wireless=
/ath/ath10k/wmi.c
> index eca6bb189577..e12fdd5aabc8 100644
> --- a/drivers/net/wireless/ath/ath10k/wmi.c
> +++ b/drivers/net/wireless/ath/ath10k/wmi.c
> @@ -4665,16 +4665,23 @@ void ath10k_wmi_event_wow_wakeup_host(struct ath1=
0k *ar, struct sk_buff *skb)
>         struct wmi_wow_ev_arg ev =3D {};
>         int ret;
>
> -       complete(&ar->wow.wakeup_completed);
> -
>         ret =3D ath10k_wmi_pull_wow_event(ar, skb, &ev);
>         if (ret) {
>                 ath10k_warn(ar, "failed to parse wow wakeup event: %d\n",=
 ret);
> -               return;
> +               goto out;
>         }
>
>         ath10k_dbg(ar, ATH10K_DBG_WMI, "wow wakeup host reason %d %s\n",
>                    ev.wake_reason, wow_reason(ev.wake_reason));
> +
> +       /* UNSPECIFIED: the host resumed for another reason. Report befor=
e
> +        * the completion, so the system resume cannot finish first.
> +        */
> +       if (ev.wake_reason !=3D WOW_REASON_UNSPECIFIED)
> +               pm_wakeup_event(ar->dev, 0);

Do we also get this kind of wakeup event when resuming from the host
side? In that case, the wakeup is likely triggered by the device event
IRQ. So even if the device doesn't report a specific wakeup reason,
this IRQ is probably the underlying cause of the resume?

> +
> +out:
> +       complete(&ar->wow.wakeup_completed);
>  }
>
>  void ath10k_wmi_event_dcs_interference(struct ath10k *ar, struct sk_buff=
 *skb)
> --
> 2.43.0
>

