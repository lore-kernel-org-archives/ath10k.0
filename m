Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40617606A31A
	for <ath10k@archiver.kernel.org>; Mon, 21 Dec 2026 10:20:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=j1PPU6xK;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UC9FuMJV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dt4SaN+S
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=/D0f0NBQJmWz89FDe+TGG5nAT66DMUrG6C9azT+3QM8=; b=j1PPU6xK6/Ze0Y
	aZH2+HNWkzt2U+kXaj/+EHMnvlFfOfJscvlhZyTGbXpPg5CC8xVAsoj44ykzV0PWdXX8nHEomC5AV
	NWBF+TXCdlnMY+TyUIJPzZjnbQmodkCOTJDue5eemp1oltFdZee1It7SuRbizAjFpAI+WyrPNtDN5
	9aMgY0Zevg69mS1xmfVFRSvbAuWF/211ExqPBRaBwwCswtGZoceMlwHKV9365Gg6my3dpnNNql61Q
	ubRGLG0NU9S2BnQTuTTBfg6RqHLPEdY5sdFj04hKOY7bA/JwUYFvgi1nqxxgHJqFVX6sY4CH0hx69
	URdQGvKn4IofeFoQveFw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfaVG-00000007hpt-0qSt;
	Mon, 21 Dec 2026 10:20:26 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfaVD-00000007hpT-11pe
	for ath10k@lists.infradead.org;
	Mon, 21 Dec 2026 10:20:24 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL9nb4Y3015877
	for <ath10k@lists.infradead.org>; Mon, 21 Dec 2026 10:20:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/D0f0NBQJmWz89FDe+TGG5nAT66DMUrG6C9azT+3QM8=; b=UC9FuMJVs/4rpAMa
	TijNPg0Yjp9eR+kAHC+ZuPMeQiejC16Sr3YFYcsyqP0YDhdYjjfISm2Zkxv/Ynwo
	MDPFT2Dv62+xlov5bGbapl0KohO/Nyne9e/UDjd5qGrmL3/fqny4YItDoUcInXFf
	xB3FGqBWjL72FqX+HOzYNJl6FX7vP3t16QiM6qR/elkaeK0f7f7s1FLbBHCZDnYC
	VP7DKzdvgTFZSupdGsCzxMtQEsFwst+sbwQhHMBGvIOP+40aY5cuC/FkrylyCLRj
	scu8KJdS/wjCRN1kJHb0KXGNRwm9aMS2lyWfCrtBci4HpafFxmlZ3GXhcKRKTise
	AMsb0Q==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy188sre-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath10k@lists.infradead.org>; Mon, 21 Dec 2026 10:20:22 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-95446817e16so142983085a.0
        for <ath10k@lists.infradead.org>; Mon, 21 Dec 2026 02:20:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797848421; cv=none;
        d=google.com; s=arc-20260327;
        b=dNSMMWWN5Csw2GWIvxBHwEwiPPtTAf5SQ1O/L832iLlaCFJk5q4F/VZXETGCOVGA3V
         2Iirj/llaQY7qFOYUqKN5nnF8V5Vl2hv+it714PN8RZr4K1UR1m1jcRBE4pskimROhmy
         4eXH8CBOaCIQtQwpKnUkzuCJjSwoPmiYudjt6lnsftq7+10Iv737Tzak0qePWtyWwbfD
         6EZ/MnNXiV32YYEzLpHkNPTd14Pzqpuq05SAYdtUab1rUH73tARLCHQ0SSEhL1rnTJ7m
         1J0V5V8WaR4r8igq0WXbtoeTw5/kQ2QGKNL6cKN9877rIDEDE32udsP00iblSJ2HyBse
         DsSg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/D0f0NBQJmWz89FDe+TGG5nAT66DMUrG6C9azT+3QM8=;
        fh=83xvw0ZKgNrrelUw50ac6+03FQc6GKQrVdgpEevbENI=;
        b=oomPryQYQBNEMACqeK3MZ7qpOs9G6UNMsgvqGXISxYUE4bor88cqOpi/Zq7GY1xqLa
         TokGXSdNr1DZS1gYeIftuvcTy8L7L4PclKDIVd6cPrvAriVKVLWe1D3he/6lfdFdKunt
         l9lJQ6oZovQs/Wxogm5vMNWPkPejJK0Pjg0eCN4u87k+RBnKANOMN5M5tgr8Hw5isfif
         qI8SUzkqSzfa+sIqlP13VNIEoF5pf1hkrdToZRZcFw0OtzR64knjewQBau/azVDmxchK
         nOEWdt05oMPWMdwLWUuRD497gItpSfXvQXiemVWUTVUZ8uJyrWXjOkfs1wSlEJzGb6kR
         IHkA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797848421; x=1798453221; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/D0f0NBQJmWz89FDe+TGG5nAT66DMUrG6C9azT+3QM8=;
        b=dt4SaN+SoLWPaXMj/EteD7ejjVigYobuJvuqS/MW2B0K4eI/OaYduFpN+US/66O0Ch
         g35tI82mps9SAi8NGAaXxTgHNmiKMqtFh0Oz2t2Q3rWyR8WpR9DqcrHTzfljTMsIfDQ8
         +5BzoRh9JZQGRhRPn53ccRLIaRh1BL8ZV8y6GbxZrCqhELwhOUOxDaNZVKs9khiezH2d
         3la1zN3tTJh0Bhmrb8PjYnBz6rArUcbmI/Jbb6sfME9i8u+fRNXAwbpUd6vUur7mL+Yo
         O7IlQo9zQL+GQs255EoisnmDkuX+XPOfKD7i9dDx/x9/VvXS36Gyea8Eix8jDLXPIdSW
         ukWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797848421; x=1798453221;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/D0f0NBQJmWz89FDe+TGG5nAT66DMUrG6C9azT+3QM8=;
        b=pUU3iFou8nok7Onq9jkBRK8AKcHPpnnjdOkwo2y0VWQA2XITaBQDS/DmGCC83UZ41b
         WnafQU19VttZqDkZuZ6Hpeky1gL00x8b1UPA2MQoPbsbgcXZtVVRfH7C3BZVr5NJzzCN
         4YwPrByCgy6lmwXRuRjRiJgNlaXgBO+yhInEe5O7VFkjHTf878MDYA2hxPaEj4psy/6p
         pvkIDy8Qn/IbbMYjhkn3tnaPVyc05vRJHCD9Pp3fYnwKjKxATwlM9oVfmDW5IlfIpI3x
         D1ich+vy27HBQ7u6D7b88EFJ0kmIBTzELmOk48zKJ9wm6o9PAo73V9VGn4uuSMbWs5cG
         7tDA==
X-Forwarded-Encrypted: i=1; AL+hErF7P3ohg/7YyhRCG9cjJwmXUyZC+OlP7PhpX+qxL5Bb3a76IK0l3aLxFrDCrDH34oL3pOtwzO8=@lists.infradead.org
X-Gm-Message-State: AB4q+uH1FCb0XHejXJyT3OlfwEByPDoPLB0jZ2ZTFg1GRdqJbcdKQ+Ma
	V2QFSR9836J2lp3x8Gu5Cnov5WaVjlCPZfkIZatpib/q1iOS/wdS2Wrl66ESxPHWGiRwFzyB49s
	JAPH5e86t4BBONwk+px79TMy3C+giXDCN+4Rxt7Aig1mtmFbOr9f2WuwU2ZfVHoXwvo8Vy3m4z0
	LZlHYMO6XqCMbFVVDBaPAmvmHWwobZK1ZZjTUi1bQ=
X-Gm-Gg: AZFdTZdEOl178QuNn4XWpSPFiA5pOWLwZRUqHBHkSklYr1441h0CW5//SvK9o16tf8L
	Hc6TE2V0LLnW25dnHMOLttYcujmFY11wBGtMMrZxNKehtcMRWdKixXBySTQQuOuHNiXtIWeas3u
	OC/Q9a8XcW/syACkpKwTKUylT6HK7RWKqJJiI9kCKlTEgkfEaDvp1h4GyxX63ohudNM68+699J6
	yItBtCegbUX1XIcTigmvwId9Xa6gCk0moAUB4XF5MSAx2hH+OwY3QgHQRSWwcXmNGS/62Z4cDPq
	lxHtSKBYlYN1Ty5a6ff861aPvlJVgypzOTk2mbo=
X-Received: by 2002:a05:620a:2941:b0:949:7bb1:ac5d with SMTP id af79cd13be357-951dde97ea0mr1259962885a.38.1797848421600;
        Mon, 21 Dec 2026 02:20:21 -0800 (PST)
X-Received: by 2002:a05:620a:2941:b0:949:7bb1:ac5d with SMTP id
 af79cd13be357-951dde97ea0mr1259958985a.38.1797848421109; Mon, 21 Dec 2026
 02:20:21 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261215204826.32040-1-tomaspaukrt@email.cz> <20261215204826.32040-2-tomaspaukrt@email.cz>
In-Reply-To: <20261215204826.32040-2-tomaspaukrt@email.cz>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 11:20:09 +0100
X-Gm-Features: Aa3M54oJCCuTbRBG0xAmb9N009HzNOGZaL_VzOXIolmB4Hia1nzQyvc5D958GN8
Message-ID: <CAFEp6-2bcpvcEBTO9u=jW8eN9OJRKfQM3fB05UDDzPPJDH-rjA@mail.gmail.com>
Subject: Re: [PATCH ath-next v2 1/5] wifi: ath10k: complete key installation
 on WMI event
To: Tomas Paukrt <tomaspaukrt@email.cz>
Cc: jjohnson@kernel.org, linux-wireless@vger.kernel.org,
        ath10k@lists.infradead.org, a.bondar@8devices.com, felix@kaechele.ca,
        david@ixit.cz
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: JHZ9K1iyf1Al6PG_QG79gAwsolJM_cTA
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfX/7JXCaLDqQE5
 2MyFcGAOaO74wqlrYQA4ArnE3EBXykv6KfbYNQWvJWqkFIz3oHN3NT9Soj5ltOv6L5lSNTHsvrC
 f/ghPYK0Vgjadpd/74lWsS0J/IA737Q=
X-Authority-Analysis: v=2.4 cv=CK6/zhrD c=1 sm=1 tr=0 ts=6b28fd66 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=eoimf2acIAo5FJnRuUoq:22 a=htAdOrBty9NNaBBOsKgA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: JHZ9K1iyf1Al6PG_QG79gAwsolJM_cTA
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfX2z4uriZFhScO
 XICGcs1VH+5tfr2W16FORc884Et697ybuucL6MxFrhmY38qW9/x4Ymv0DGGAxBQBr+LJFGzB3XY
 VotTrKgnrIPKOIzKbUN96AxXgK1PyjlTiTW612b8W6OTobcioovWt959H5z11MzyJbEaVvg+ZA4
 Nv6ZOEWPWNqoJ5FIw5P4zTpowxlvcCUNaGPvPi9FdSbyyrDmKAnJX/TWq80X37B/9xPmPxD5ULk
 5tTHKAPj/I5oqxTCQ8gJtmlwZ2FFuqaSzhsn8do/+lIdXSJpS6zgfYmjBDJlCR8rmLMLX5em6qO
 DwQHre1c4wvey+gJ2rnjKB3zJaojJKD05K06OFYKFrYfv1J0KQObSfTd+NSlGXK7Xor9EO2i3ti
 vC2W6nBJQ3g+CISbBFCylQAU/C7gKn1hQYIOdkpLyrMuL9K2/IjhlAjqd1YoXYCSgqwMpD5DbN3
 7YOdbqf6mWOjo0DcUcQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 bulkscore=0 suspectscore=0 spamscore=0
 lowpriorityscore=0 adultscore=0 clxscore=1015 priorityscore=1501
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210026
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_022023_291550_471145F7 
X-CRM114-Status: GOOD (  27.03  )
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Tomas,

On Tue, Dec 15, 2026 at 9:49=E2=80=AFPM Tomas Paukrt <tomaspaukrt@email.cz>=
 wrote:
>
> Key installation waits for the HTT security indication, but some
> firmware sends it late or not at all. QCA9377-7 (USB) sends it for a
> group key up to 5 seconds after the installation and never for a
> pairwise key deletion, so the wait times out and the station gets
> disconnected:
>
>   usb 1-1.1: failed to install key for vdev 0 peer c4:93:00:3b:6c:f9: -11=
0
>   wlan0: failed to set key (2, ff:ff:ff:ff:ff:ff) to hardware (-110)
>
> QCA9379-3 (SDIO) shows the same issue on group rekeying.
>
> WMI_VDEV_INSTALL_KEY_COMPLETE_EVENTID arrives within a millisecond for
> every key installation and deletion, so complete the wait on this event.
> Once the firmware is known to send it, stop completing the wait on the
> HTT security indication, so that a late indication cannot end the wait
> for the next key. Firmware without this event is not affected.

Is there any reason not to move the completion entirely to this event?
Or are we being cautious here because some firmware/hardware might not
generate it?

>
> Tested-on: QCA9377 hw1.1 USB 0.0.0.111
> Signed-off-by: Tomas Paukrt <tomaspaukrt@email.cz>
> ---
>  drivers/net/wireless/ath/ath10k/core.h   | 1 +
>  drivers/net/wireless/ath/ath10k/htt_rx.c | 3 ++-
>  drivers/net/wireless/ath/ath10k/wmi.c    | 4 ++++
>  3 files changed, 7 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/net/wireless/ath/ath10k/core.h b/drivers/net/wireles=
s/ath/ath10k/core.h
> index dfee432615eb..1d325b4e4203 100644
> --- a/drivers/net/wireless/ath/ath10k/core.h
> +++ b/drivers/net/wireless/ath/ath10k/core.h
> @@ -1154,6 +1154,7 @@ struct ath10k {
>         u8 cfg_rx_chainmask;
>
>         struct completion install_key_done;
> +       bool install_key_wmi;

Can make the naming a bit more clear like: has_wmi_key_complete.

>
>         int last_wmi_vdev_start_status;
>         struct completion vdev_setup_done;
> diff --git a/drivers/net/wireless/ath/ath10k/htt_rx.c b/drivers/net/wirel=
ess/ath/ath10k/htt_rx.c
> index ab2d373b4750..72dc3d928168 100644
> --- a/drivers/net/wireless/ath/ath10k/htt_rx.c
> +++ b/drivers/net/wireless/ath/ath10k/htt_rx.c
> @@ -4180,7 +4180,8 @@ bool ath10k_htt_t2h_msg_handler(struct ath10k *ar, =
struct sk_buff *skb)
>                           __le16_to_cpu(ev->peer_id),
>                           !!(ev->flags & HTT_SECURITY_IS_UNICAST),
>                           MS(ev->flags, HTT_SECURITY_TYPE));
> -               complete(&ar->install_key_done);

Add a short comment explaining that this preserves the legacy behavior
of completing the key installation here when the firmware does not
support the dedicated completion event.

> +               if (!READ_ONCE(ar->install_key_wmi))
> +                       complete(&ar->install_key_done);
>                 break;
>         }
>         case HTT_T2H_MSG_TYPE_RX_FRAG_IND: {
> diff --git a/drivers/net/wireless/ath/ath10k/wmi.c b/drivers/net/wireless=
/ath/ath10k/wmi.c
> index 67be6e8171cd..3192647e8816 100644
> --- a/drivers/net/wireless/ath/ath10k/wmi.c
> +++ b/drivers/net/wireless/ath/ath10k/wmi.c
> @@ -5339,6 +5339,10 @@ void ath10k_wmi_event_vdev_install_key_complete(st=
ruct ath10k *ar,
>                                                 struct sk_buff *skb)
>  {
>         ath10k_dbg(ar, ATH10K_DBG_WMI, "WMI_VDEV_INSTALL_KEY_COMPLETE_EVE=
NTID\n");
> +
> +       /* the HTT security indication may come late or not at all */
> +       WRITE_ONCE(ar->install_key_wmi, true);
> +       complete(&ar->install_key_done);
>  }
>
>  void ath10k_wmi_event_inst_rssi_stats(struct ath10k *ar, struct sk_buff =
*skb)
> --
> 2.43.0
>

Regards,
Loic

