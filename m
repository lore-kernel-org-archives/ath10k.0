Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBA04606A31D
	for <ath10k@archiver.kernel.org>; Tue, 15 Dec 2026 10:40:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Y/ck5o7g;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NBt38VRq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=D5Dr/J3H
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Sc0veU8+KNftN+XCLpVP9c99lVudv6l2Nn5UfwgE5x0=; b=Y/ck5o7gxqxuHN
	aZrCrAIZ9db2CIlM77fJrUVjDO8ASnaZBoKj22JXoowIZeTuAamZsLNzHeHzI+m6iNyutgR6zgOUa
	9N8C9dAqK6dthz47dll4mcw9wuLl5z2MKz7/NkWffcfE3wx/kVd5eIpnafyVWxMZha3fp604mqDyH
	9hjGpSOSzeSj2S/iusYlm1WfnOVnsZ9Q7WYGK9TdX77Q5q/B7mtkJTQWGBE+cAg5Pcs9kHNEUPcAM
	lQSwVtns64VI4rBlT5oSw4fOb0p7+qmRzJI0IfewQbtDXcGkw5SohEiWBREUwfzKVHwqDR/gX964E
	ZgYgTo1jRRuZdd+uwhHg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdPxB-0000000ABrz-2wsf;
	Tue, 15 Dec 2026 10:40:17 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdPx8-0000000ABrG-2r3o
	for ath10k@lists.infradead.org;
	Tue, 15 Dec 2026 10:40:16 +0000
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF96CNZ2763029
	for <ath10k@lists.infradead.org>; Tue, 15 Dec 2026 10:40:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Sc0veU8+KNftN+XCLpVP9c99lVudv6l2Nn5UfwgE5x0=; b=NBt38VRqIJEfI310
	Db7fGRBIyi/6A9zesTOdeXMHsMqk3uux9k9qXLbmaMRuNwtp9n9GKjAA2Hh/bIft
	cMtiHIv/Lw1muMvi46Xzp06PTa0/eMiBkZ5tnkZO4nrO9L28XdEUsQ4lP9BgeOkd
	8QHdGBCXiT+n82CaaX3zoUfV5WIGFW95twi/y6Bo8CHAtD82VA4iYjTH1DxcwRZ7
	hLIpdbgWJS9y8Uo+cf6ohTQHkv1nFu9Tu21ITvVGHTjM/wZ11fW9N6F0XsoeFmbI
	YZ9sRsuzbgN3XgHJSNqYhbzPyR/tSpzXcOJdqq/ZC3DJgdyL1VdcSsFYztvPWMnv
	7HLgTQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr5sav4n-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath10k@lists.infradead.org>; Tue, 15 Dec 2026 10:40:13 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94b075c37aeso142927685a.0
        for <ath10k@lists.infradead.org>; Tue, 15 Dec 2026 02:40:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797331213; cv=none;
        d=google.com; s=arc-20260327;
        b=kOk1uLb18KUCFEKKjgKI8USnZrbF535LvRePcCN/Cg7B8okJyHCOOwtMWnRpRiwy3Z
         ykg3DKFIlmPtUQXGrkCdDxm3hyRG6qXau50M7DVpaSwAErenHvvIPJD3jQ/HlgdxjxID
         OvsPbmvIlhQHvYwG7bSR3NiBDhJzfMb/RWv+eb6yBsCoKqkh4SizQ0fXY3ORegAlhKrI
         8/AFf80oyCIy0yqlkblsVgzoQg3a1pPy2v8ewcKBXk1lf1TmuYx0r2MdDp9VEVjRWEnN
         rQjDdYJAbsGAcI8y3msz7fZD9Dae1o6demIZNbnbfaPLQdXE3DK5aYLw09xZp3Ebc8v8
         r1Fg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Sc0veU8+KNftN+XCLpVP9c99lVudv6l2Nn5UfwgE5x0=;
        fh=gXgEBU9EX1+s5Yema/y00o0PKbHKY1IJtEy2PYMsXYM=;
        b=TB34civKoq6Uf1IZQWX67pl2mdW+ac2307YjW8D0JZd89edHgE//5LS15JZur+D4iM
         nXeGvaD3JZ0/dLOYIVZo5x22O6ctU9vpZqzv4hEun2JgoenCVRK5BAketgMoGf/xBGKx
         wZTEn5+eN0KMS1fqoMKHAiYpaycDxNOBvymk3mQpiUQmGvyju6sEEYkBEqTlzaNQvoS3
         nXZRwenPhw4d8YBBqsP9L92syAnRH/jHuwn9nWLQ0GG/HC4Vogh+qL7/nnDzDe5U1Uke
         PFMNfn4QZZkDwc9uaJRtvdJIeavikfBn7fsIC31WvflD6kZ9JBNN7jhvx+qYcQArvzaW
         XPdg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797331213; x=1797936013; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Sc0veU8+KNftN+XCLpVP9c99lVudv6l2Nn5UfwgE5x0=;
        b=D5Dr/J3HVnrzV22btMM6LQEJfWMmel5ml44HynckgaO1UWIqlVmBfYBvDHto42o4Iw
         zVCpLVAUa6vdyl5j15j9Z08y1qLQMuD2A4h9tNiZNXWvFsqAj5gu3FKiEplN6xjoPDB+
         KhKIr6bHMmRxvyvqtYAZjfDJFKqdjHUcfb/fWPZctftqrgm2v+il9RcuLtPmIGFK0ULh
         YWCbkDFTyVLHXXCIZAhxs8eGBzBS0eEoe9UFFhhLFz7MGK7QRFgWgccXr8DO8gpD8qOA
         z9xranGaYcbTWkJedOMz8x2edIuYjcuf31jipXLDy48jD1LmhXSjmtEu4vZ8sXZ15hkD
         5ANQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797331213; x=1797936013;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Sc0veU8+KNftN+XCLpVP9c99lVudv6l2Nn5UfwgE5x0=;
        b=iHsEl5Bu5B8mcljv1orH7m0iQ18Rbcr4iyqCyxQljX8FcKwxTQDTRidM7EYBbzRGNz
         +ktck3P9y0418jIWatlypCisKxjF4jkkmHRaITg03v+Ow01sHoCbbnJIR9EQHSt8KziK
         PfmFXxLSS21mXNeCPVJaIMX4yy+TK24hVSzfttk5dq1amttM9/LqSpnGq2FTVsfgRJcc
         Otu/zO+LrQB7YC+PjN+Zww6ksNu1f0dJ85CQz/zNd+KaNq9oa58yQGK8mBFyMfd2r6Bl
         mulkbe47k6A0FHtXAXxQDI5uwsDOhUvX7VIc0kZ9Uode5u4EViTLBwR9JWWDU1eFK4Ml
         cTnQ==
X-Forwarded-Encrypted: i=1; AL+hErHg/CP7jWJH66y2UqfHAKRBzAkIbTaVtOX3zY9xfznpaK3eptC9rKPms7HiKkArPJHrNbfKwYg=@lists.infradead.org
X-Gm-Message-State: APuU4Z/4su8CTy+2v1NHOobL8bk0hB1L01BuVhTFNlKRvA+LPeF+BGAe
	1UG2Cnr3EXWd4ZHzsVFPOI9guYbodiRphjpwLjEzmhowi1MRZ7HifcRbeKcU4ZsHgOL5T8+Ga9L
	T3ZTTTW6D7LUBZMg0LBXJJjSl/82f/hdtxd8M6VOGhkuPh14jVGFjQjhzHViW7hu/t/+XmqlVVX
	92UmsYFSgOzbxTs9ytb2QxNhqLSfG+UcB0MnOx4DQ=
X-Gm-Gg: AZFdTZdmbVKqVU9rESqou6UJZR6Nr+UjJvvoRvG8D1LIHHHbfrMfZaB0LbBPoGBBYaD
	OOfvdVDLuOUI9fb+YAg/m4n0f0IURayu7LiQLdDZSmtqDD5vbPd0VUDaGkK5CxUxRRUjbYf+Cmz
	FA5LtgTpWEs4I4H+8uKWqcEH7fNeWU7I78Z4JJxf3GmjCFkt5pYXkgKPX4h1pEL5NDHkqgEIjeG
	j4rIvIeP9kgBDQPdfKPmeBTaJtleXOgrH3bvGPpKpzhM+Yo8j5TCFxM2Wbnr5zISSVqyUAaXABM
	5zOADiDmgLC7bSHag+RT9TG0dr2grJKUGRxFMuQ=
X-Received: by 2002:a05:620a:a996:10b0:94b:fe90:8697 with SMTP id af79cd13be357-94caebfddbdmr204198085a.78.1797331212965;
        Tue, 15 Dec 2026 02:40:12 -0800 (PST)
X-Received: by 2002:a05:620a:a996:10b0:94b:fe90:8697 with SMTP id
 af79cd13be357-94caebfddbdmr204195485a.78.1797331212367; Tue, 15 Dec 2026
 02:40:12 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261114090737.64348-1-tomaspaukrt@email.cz> <20261114090737.64348-3-tomaspaukrt@email.cz>
In-Reply-To: <20261114090737.64348-3-tomaspaukrt@email.cz>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 11:40:00 +0100
X-Gm-Features: Aa3M54o1tIVhJ9poqP4Qis6CiPE9FpUnyV3pNXdMa4ESzFV_pXdTO1Lfc9LpXNY
Message-ID: <CAFEp6-1nC3sOuduQ4mcw18M4u+fQtE43W_qVVJurTR3z-SeoJA@mail.gmail.com>
Subject: Re: [PATCH ath-next 2/6] wifi: ath10k: usb: set soft_unbind
To: Tomas Paukrt <tomaspaukrt@email.cz>
Cc: jjohnson@kernel.org, linux-wireless@vger.kernel.org,
        ath10k@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0MiBTYWx0ZWRfXwuH1Is5XmXQZ
 BQQod/b/uOH/LUPDj2Eb0GMvMOQKfXA529bMMXT0CGI0CXGczqG3HGsY7LKEuSJQ2Rr9g8QSy/+
 I8OO52wXrjrcusyRZVMTQs13qWmRvMw=
X-Proofpoint-GUID: Ko4LZdtJCo0KAXB6QBhVgpjIDSw3XmKM
X-Authority-Analysis: v=2.4 cv=N8S8hG9B c=1 sm=1 tr=0 ts=6b21190d cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8 a=O3qhsxRifS0T_qVB54kA:9
 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: Ko4LZdtJCo0KAXB6QBhVgpjIDSw3XmKM
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0MiBTYWx0ZWRfXyXjqsgNwPNqR
 a028UwaJL80HiQl4/x8mDB/b6edtiUMP1XH4YwCg6Zn941cGXB0wiTglGuB8Pyo0l/bg5+PFEYq
 Jv0b7mOHC0AWNikFqtnBY8EWrfDcIBAlcvR9WhjuWKIuWFFDSnewgrErc86ToJIDkesp3mxffA/
 WDBgx9m3Y/897eA8IDn82pUO9FgO6aHJLbcx/JWP0hH8odnvHsTvfzrqpBvCpGHK5usPGhd/Sm2
 EPeB6yPshfL84heezktNEaKOPcCZ48KvF2SGpEt+WMJQooKA7CyQzt88Q91CSajD63njdrdNbFm
 pslBZXL5uQPXpwIhS1mGW+19OWLp1tXprpSiu8gfI5MvwyM7Vr+Ka9xl8qEBhJOJGti/AXppIyF
 bZXTCGSci6LnaG4XoGPsLFZeL1Um0npLLYXa05K7rTHpLOyNXkxe3De1osOpjCZLZi5RjfFO3AB
 BTLVTXuqNen5w+0wCiw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 bulkscore=0 malwarescore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150042
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_024015_213075_C2F62D15 
X-CRM114-Status: GOOD (  17.87  )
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
> The USB core disables the endpoints of an interface before it calls the
> disconnect callback, unless the driver sets soft_unbind. ath10k still
> sends WMI commands at that time, because mac80211 removes the interfaces
> during the unregistration, and these commands fail when the driver is
> unloaded:
>
>   usb 1-1.1: failed to delete WMI vdev 0: -22
>   usb 1-1.1: could not suspend target (-22)
>
> Set soft_unbind to keep the endpoints enabled until the disconnect
> callback returns.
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
> index 987d57a01ddf..c1ba30a1437d 100644
> --- a/drivers/net/wireless/ath/ath10k/usb.c
> +++ b/drivers/net/wireless/ath/ath10k/usb.c
> @@ -1116,6 +1116,7 @@ static struct usb_driver ath10k_usb_driver =3D {
>         .disconnect =3D ath10k_usb_disconnect,
>         .id_table =3D ath10k_usb_ids,
>         .supports_autosuspend =3D true,
> +       .soft_unbind =3D 1,
>         .disable_hub_initiated_lpm =3D 1,
>  };
>
> --
> 2.43.0
>
>

