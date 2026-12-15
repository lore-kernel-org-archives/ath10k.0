Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F12B9606A321
	for <ath10k@archiver.kernel.org>; Tue, 15 Dec 2026 10:45:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=alSVg+1j;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dMzpccLM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=e8LuJ0zJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=4e0RKmSqtFNDapz+GPSw/WPTvvyipEmWPGBV+P70s5w=; b=alSVg+1jKq0y2K
	EmpWuVkXXPz+YzE2WCc8xI/LWpH44edS0TNGVI/d7csi/AzDWj4G1SQV+dfw5nWKnR/w+wUhdkWB6
	T5gUdcsjR7sT3ZaYnu4V8w6bm7WngBi7dn1f19Pq/v6UUljVuWoqyUJaNC+MfkuV1KUAnHbIhbLey
	Gw3bfz0C8o6vuNn3G6tTPUsuQVLjqJy3Q6+Ht+vDlXHkn0AL/4zMq0cg8Lh7bSl0/dUEMo7oDW5I8
	qvekxuNjOwXEV+xQsE0H8TM4C69iNpMSIr1l0fZPgT8j32YYOY48pNRp7NLq7OJwHLMAa1nlrkgA5
	u+oXp9jd1zJGo3Fvv3Tw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQ1x-0000000AEVy-41Wg;
	Tue, 15 Dec 2026 10:45:13 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQ1V-0000000AEDs-2RgA
	for ath10k@lists.infradead.org;
	Tue, 15 Dec 2026 10:44:53 +0000
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF9Nq1n2932534
	for <ath10k@lists.infradead.org>; Tue, 15 Dec 2026 10:44:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	4e0RKmSqtFNDapz+GPSw/WPTvvyipEmWPGBV+P70s5w=; b=dMzpccLM6peVkTC3
	E8yyxni4TokAH18IiIG4h8A7FjliR8gt+lzfHAS7k6q3PBW/Cjgw1eVCOHuqva4e
	mrYpSoU2Rlwl0txwrlMjRUrTYAF7FjJ47WQaDzSHT+8Z5FlyRK3Weyg1o5C23SSk
	nrcknp7UTuuobak73CEuRCp3ja9KFa4KkBvd1Ldgfi0JJDP3qp7KHfFfCSJ9hHId
	N921x+enAbT3zeeusfYh5L6YZHRwo22p9MgjH4caZNS2Yfd2tw5Fhn4HDD4GbmU2
	Y+u5hQlxCqiU8J+YBYRs0HxIJA2+7iZyIVE4myhWHvYcdJTv++Ev+K7DmAFuxW3W
	xfbiIQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjwd51tdj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath10k@lists.infradead.org>; Tue, 15 Dec 2026 10:44:44 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f2c0e6653so123488085a.1
        for <ath10k@lists.infradead.org>; Tue, 15 Dec 2026 02:44:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797331484; cv=none;
        d=google.com; s=arc-20260327;
        b=qSK7t/L8eMGlncVEnB1m6Uhi3XV0iawsp+pjX3ZGQQIIr5f8APxEjItaYez60fOMJb
         REEjZwq/K9UEpcJEVL4valruFKlSvbU8LQ/wfV9dUcP6faHdpjUtd7TNnwu7FSbg4ieY
         fTxp1DW2Ulv6SUdAhpRcglmXlvePGbRS1VNX3GHPTby4AevEhvjcEE8LvYmsSEAWQCNk
         UAqgkS3YglDyPxB92m0VdFaf8zHgHfN5EeNjLF+o85fi0pJUylPA9KMFNkahVBG8MDmB
         PQuNZ08Va3XZNsZi/PLHyZveycgKegp5cp9p4BKR9uOiaMjRQJ/AqMmDeoH1sHlZQY54
         70WQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=4e0RKmSqtFNDapz+GPSw/WPTvvyipEmWPGBV+P70s5w=;
        fh=m8aT+w9TgO0HjBd6kUBi+ckvdE6dx0ab3IRQCO8ukiI=;
        b=H8/qIQnHbzt9C/FeIwY+nFqb6u7KSYNF8UFAzTS+EdTSgugCSyTr1J2oyCzxEIGyJ4
         n0aBAG7vsVx7d/MeupamrZcPVHfqRgJ+hAU+fqUjces5xfNZptmvM1f9UBuPtHCb976y
         UEskTbPwjVKLlkE/eIv1QclVZ2WtlXaVoA86R6YqVZ1imx7wEM0olvU2nUIL1M5uHgrs
         jEa1ccGaLIVa3Aw8PlTiMsTvXR4motBJLwJw2aVkeGBImSdWj8+aV5pRK6f6/eH2l/yX
         PRP70/7T39UHM4SglLmKrfQPWQhIZ9MT+TLURoDHD1mGcssjrYhhBY18t4JtC0OPHKB9
         np3A==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797331484; x=1797936284; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4e0RKmSqtFNDapz+GPSw/WPTvvyipEmWPGBV+P70s5w=;
        b=e8LuJ0zJcGyNYyWmrT/VxjtYz+um5+ekNFwi5hcEAZxpKgcAlqORlUbaJEMQW9xCpc
         bo1jhpD3Tatj0jZbyyz9/4DNw3DaerG/dyBKUlec4CpvVUU0iIqjSDvq5Lwbtix446X7
         afWOzl/BGLETKx1R/QLGqs7d2GX1pEXUCMRUui93KdgvN4/8Ed9c49GYn5hGELtIJ3t+
         ptiyAUU0j6PlIli05XlUOv8lhP/guiboafMBLGSvNXJAetOpCOGD+uRu5sP31O/icoqR
         Mq6/CNgzmwld4s37A8b4Yq1ck3D8DNJZShvBda44bcroCe2qrRBKn1Dhnhy2kMZ9iLF9
         w7HQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797331484; x=1797936284;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4e0RKmSqtFNDapz+GPSw/WPTvvyipEmWPGBV+P70s5w=;
        b=k2blqHaIVukDjiuyj/AzQVKlp6atbDBAUV4gAaU9JKE+2y+E4JjiE+rdFKnWnNUneF
         PzQAm0ZT9KLf2YQxZ3H0pNZcL9nMj87OK/0Y6gfD7JGizPacro/0P0TAZALRUZSJk6lI
         h7RDPIhvjJc30J5Y1sOsajdNC8wdKqHQFapGirZBQcsoP6wP6syzi+abgfkqeyZnRPgq
         +i6tPwB8pTwV2s7BXkG7ITNcXbOv/dP9OnZ5Y2GXgWGU2I4cGEbfcWtYpcxDv4jwFInM
         9LNFuiKe1h8Zj5tJKEGADul4/trJgmxjUNwlbB01VMC5LLRetjmGH/r6JWvpA996muEJ
         PiYQ==
X-Forwarded-Encrypted: i=1; AL+hErFK/o+R6lhSiIY5x/Q7nwgIM7s1kU7ovtcVp/j9Ai3Ev7u4o470vWKPbVC7pIAdfBEPZU5jaqI=@lists.infradead.org
X-Gm-Message-State: AB4q+uEVnd2KPm6RElXgODu/ZGLDR/5sRlGUrhEj27HVgXpbS15fZNWH
	8rvB5p6CAplke+rQ59borZqcz6Vnh37PwtmFbTGFgjfG7VxQLTIGo/5Nmp8yEAQqQJ3DmCVWNQl
	Lcz2OLeZbYMQXHKryvcwdsgXYXI48pnVacno566Qh/2kZSZIGxjL5melmS3D3uCnnsoDc43msHI
	S/w1QYY1wR2aVBjGsoXWzSM35MN7SJftAkDzOOsMy3EAlSgHRWrQ==
X-Gm-Gg: AZFdTZdpdAHw8yFZRyNFQ5QkstmxCYw7jJS5T0abw0qpIDbM8S85U0h7cZ9Ud/2f01Q
	RsCq3bJ+6rQwKrUg0YK1VB5TtHnSrLFyXWV4dll74IT/ZsmVTirB9k0WZXXF7vnbg+fbuzse2by
	Uhw3Pf+MfrBI+t7niBKyynCFUvz8HGAhUn4yUDoe3LcNckZOEIpdYBh8SZattEzJQCb6NtCmyMT
	KdhuNMeoC4SlFUKkr74iTXscUU4+7kQXGZjOms7pqKX4s+djGs6RLF2RjST7IXbWl4xwlo09PpV
	l6xhPVhc5facAUOff7nBdIroM3D59Ct3XJp4vpw=
X-Received: by 2002:a05:620a:269a:b0:94c:b110:81cf with SMTP id af79cd13be357-94cb110961bmr236886585a.58.1797331483891;
        Tue, 15 Dec 2026 02:44:43 -0800 (PST)
X-Received: by 2002:a05:620a:269a:b0:94c:b110:81cf with SMTP id
 af79cd13be357-94cb110961bmr236881385a.58.1797331483348; Tue, 15 Dec 2026
 02:44:43 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261114090737.64348-1-tomaspaukrt@email.cz> <20261114090737.64348-6-tomaspaukrt@email.cz>
In-Reply-To: <20261114090737.64348-6-tomaspaukrt@email.cz>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 11:44:32 +0100
X-Gm-Features: Aa3M54q6xRZ_mDN5wm87hr9BB7tZH66CUJnd2Ev3g7W-Ys3y2kMe7COpVvPQutc
Message-ID: <CAFEp6-0eeDWWrx3hmfrWZNEgRSYxRubtfWeFnVZn_pfFxUz8=w@mail.gmail.com>
Subject: Re: [PATCH ath-next 5/6] wifi: ath10k: usb: add device ID for Atheros QCA9377-7
To: Tomas Paukrt <tomaspaukrt@email.cz>
Cc: jjohnson@kernel.org, linux-wireless@vger.kernel.org,
        ath10k@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=I9Xw19gg c=1 sm=1 tr=0 ts=6b211a1c cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8 a=lxSLIqpKKTIRMb7SvDcA:9
 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0MiBTYWx0ZWRfX0WnlXryDMbEq
 8O8VAqDZGObjwChnl+XD+beE+8q39Y9ootWXge2gCpc1wy2GLCXPq9U7r8xb1Kr0hBHAXVGK3M8
 GodlWPAgJnwAmzKaeanacj3z8ievhn7G+satJA7DHKD0ck6Oa/G3OqOvEfnXfs686ZlwkBcenaJ
 PsZU6YhWt1aH9iXm509TBFu/LFz6AgUsGgMQuwGAtZhQtDocZHdKSBsQ8gZWHNhysGumRCc4zY2
 5DYAJGgiRdDxFm2fDz74KvET/yUQB8tDEwuvyiH2EqAFVpDCGc123VNgFwV9fmR2HcI7Y04GgHz
 Kk3UTaw7nHr2EGxnlADYpmhPNZTZ846to4wuMZEt/9ZHyUKZIidu5n9IryVds+2xT2r9G2AJkyI
 MltxaUl5/Zv1rAtuYAnN69H6cjKlkwlk3NHnrjjD/7YPilHxy2J/E9goM3O2cKb3IbnDYN18AAL
 0FDNdDeoLm6KyOYAFKA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0MiBTYWx0ZWRfXwDD6JAC71nom
 YEGjwNB0QsbCnFkJcEFPTihuP6nJxAFjU84GUIrdNSdOGJ+zOg1+B1NCJhMU0BdfxbfVJJtf7Oo
 FSAYFRTC+ccxfvZZrdlz/sMrat1/cbQ=
X-Proofpoint-ORIG-GUID: SEymiwZxg2IFQD9N-2K_ON5EcMBVNXGH
X-Proofpoint-GUID: SEymiwZxg2IFQD9N-2K_ON5EcMBVNXGH
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 adultscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 suspectscore=0 phishscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150042
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_024446_821083_FB314447 
X-CRM114-Status: GOOD (  17.03  )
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

On Sat, Nov 14, 2026 at 10:10=E2=80=AFAM Tomas Paukrt <tomaspaukrt@email.cz=
> wrote:
>
> Add USB device ID for modules based on Atheros QCA9377-7 chipset like
> 8devices BLUE bean or SparkLAN WUBQ-159ACN.
>
> Tested-on: QCA9377 hw1.1 USB 0.0.0.111
> Signed-off-by: Tomas Paukrt <tomaspaukrt@email.cz>

Reviewed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>



> ---
>  drivers/net/wireless/ath/ath10k/usb.c | 1 +
>  1 file changed, 1 insertion(+)
>
> diff --git a/drivers/net/wireless/ath/ath10k/usb.c b/drivers/net/wireless=
/ath/ath10k/usb.c
> index 71de38111c5e..9804ea0ffacb 100644
> --- a/drivers/net/wireless/ath/ath10k/usb.c
> +++ b/drivers/net/wireless/ath/ath10k/usb.c
> @@ -1156,6 +1156,7 @@ static int ath10k_usb_pm_resume(struct usb_interfac=
e *interface)
>
>  /* table of devices that work with this driver */
>  static struct usb_device_id ath10k_usb_ids[] =3D {
> +       {USB_DEVICE(0x0cf3, 0x9378)}, /* Atheros QCA9377-7 */
>         {USB_DEVICE(0x13b1, 0x0042)}, /* Linksys WUSB6100M */
>         { /* Terminating entry */ },
>  };
> --
> 2.43.0
>
>

