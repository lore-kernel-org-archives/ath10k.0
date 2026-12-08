Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F38F606A31D
	for <ath10k@archiver.kernel.org>; Tue,  8 Dec 2026 19:38:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hXs+N6OO;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=B8uMnAAW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZH4WZnUk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=/ENb4qOxufEfv1zeNSgxnBw6Ho/LRQ4DqMSA+2T9JW8=; b=hXs+N6OOG4oLPG
	UUKFIFb4/EHu09OZkx/Dk61+KFk6soKo18j4s2tXJfmXpB08XKiATWybtIzd9AuN93WOsBZGJJr2Q
	hvzOloJaepwjprcDTkJOUwxIDOi8z29cGdxc79TTV0WN7zDGb0CSjoWFo63zJbm5iJiIELX1Y/zDk
	Yfx7XSobdVtOnDMcvAIW6q3wY54gnmY/40I1T6FY+qfiG9TJ7MveqUb5aWbFqZZhP3ng6NK25lkEN
	F8T/wGDNlfPtG+AOy7lMM90fEJCcq4pwTnAl876vK98UdTyy5ToGYZnu2EZ9+Zt6HmerN2jySFEVy
	mFBAM57lWEso/Owvl4rw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb10k-0000000AAr3-1LBX;
	Tue, 08 Dec 2026 19:38:02 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb10g-0000000AAqX-3MIE
	for ath10k@lists.infradead.org;
	Tue, 08 Dec 2026 19:38:00 +0000
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8IqRpl3210634
	for <ath10k@lists.infradead.org>; Tue, 8 Dec 2026 19:37:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/ENb4qOxufEfv1zeNSgxnBw6Ho/LRQ4DqMSA+2T9JW8=; b=B8uMnAAWG6b89qz8
	D3bbTgBp8SZl1NjuY5XHk8SxvXAeqWOnH1HaMmnEvywZ/zhLJjHkFJ8yr1VhCQo1
	69phffNLaczCstInBbs1UuxC3rlpEVrodxlh4moPFr0EE3HhPqHquaqdVEsglxmD
	vkJ3X9ZqOv7bwAA8N0EI5ds6dtsGTkfbrBbLhajiL5a71IU40+Zr8hIB/90YhWeM
	tmOj8QxU1JqsJfXcs+rsGXH5FJONBftWJDDS/k9NN+u4ZpWBLvNoknokcy49ywgb
	igodw8KvBOKG7DgaHacQJc5zJ0LgyzLrDLnsuG2KUaoWQb1Uh4ZdcncPcFHbW9KS
	FKxJeg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee3etqh7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath10k@lists.infradead.org>; Tue, 08 Dec 2026 19:37:55 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f32050e72so63710685a.1
        for <ath10k@lists.infradead.org>; Tue, 08 Dec 2026 11:37:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796758675; cv=none;
        d=google.com; s=arc-20260327;
        b=mo1H8FeWq7Si0sDkoZZ3kKASlKhcnj0N5/uuXMiPgolcTYZWUXbJ5swTrwC3aKx/k1
         pygi0VCbPYMadOUPoEmCIm2eaFuRhV/DJfRrTv9RWAZ8iYFb3kgfTeLStK3ggazRnqEd
         9tIQ26vBj7lB176w0sn8JZRNVhfqQs1mX5L8dJ3iYQJcTgXX2O6ZnoviQ0jmsW2ph2Yf
         UauKGWdicNidTvIH8/78yGzQjeUo8DTf6Ju0QaEZH8Ju8n3ROrXpf4it1J7zfc5E5m4r
         lmtMWxHQPydCmougyndwnJOt/VvsppGDz7QobdOwLfi9e4HHHttUi+6OM1+dCsPC98GY
         PVoA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/ENb4qOxufEfv1zeNSgxnBw6Ho/LRQ4DqMSA+2T9JW8=;
        fh=xInG7ZNyeqPuY7cELnLtyX4efMZOiJ3GEtSQXH629Kg=;
        b=MVabY6x/q8gygtUHnmExlqxQK8+sjQWH/h896s1vk6yiMzniKzd/hRssI1VeX9wi47
         Bwo3p4S0PjFhJscIcN/JZWijc3i94ns0QaKo/OVFWSCETBdSFCVRw9U4vlpsaoNrO+m7
         odPMcEM53sNH6VKaFVvDvoPZruQSnsGqbmX3pat1OuFNhGtFkUXA5EOZ+ufpztA4Ck8f
         Zczr3HFIzA3yQhRiFWNyIVqYntXGuQb4fwZmiR6vDR/mp6n/pgffOCnw4aIxIPnmTUNe
         TwPwYcX+7GJIv8PWTimfqiCH7sOMQ0Y+lqEOHs7S+sO8w2UwH7AE+NxBzaKDNjD4DU1k
         I+FA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796758675; x=1797363475; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/ENb4qOxufEfv1zeNSgxnBw6Ho/LRQ4DqMSA+2T9JW8=;
        b=ZH4WZnUkZUG2SJI2g4tJFjLodVzuejH1JIn9Fv9BTsX7LWAj6xzbdvJ7c0wNCXz9kS
         vn3FAIWxXXsOAJK2Sgau5A3RBBrtLJfKqmod+cYmsiOLH3V/y2B61qFKpy/lOW40I3eF
         glhfay74tsF4F5pe/vyP/wGFDGq3YPDaq04bF7NXtu6osF6PYdWLsxlaTHNSVFcZ8/MI
         2VWpQXy07rakqMnNhBtTe/tHavMOFVNH/h89Pp+o+oqKMZySAX9iJ9fXmhKnEQBtqGOL
         6wLlRe0DEkdubcMfXXqaoeBMZ6lLLhyHzOA+i4cyCn1KcPGi49wBOIDB/MXLtT5M1Wl8
         GUFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796758675; x=1797363475;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/ENb4qOxufEfv1zeNSgxnBw6Ho/LRQ4DqMSA+2T9JW8=;
        b=sDz8lTZfr+K2DqoHXBWwLGFPsq9faVMFtRu2LBulmdIyogucZa4sUWgUqarMwLO1z/
         4MjgEImuQ3+u91u+Df4Lk8NoT1wUTaXPlQ/zel+NWCtcmddd9cxCIP0UcCblo9UoG8YJ
         oEEE+TGqa6rA7vDLSVM/O4V0PjBcmDJp0pYeQWKktG2L7YCGlTIQoD43a0xmCGm10zoy
         Te36P/zBHvAp/VgcUmOWLlx5d4yW1XOs3ivPYVMt/0bO/GHpmMmuSuObUJw6NIHoYzVF
         er2BhKz5bnLhF7Oh0MKgBNhBDCSlHMGeYHkyi3XK2O6k5Zzwlu6xwLO07rHxBkeoXJif
         9uSQ==
X-Forwarded-Encrypted: i=1; AL+hErFXvTDCl1kL1Hr++cDkbAqD1QTBQ5o4Y9NN6VnYOxFAbCE2k85Lz56tmRu4qRyQeqtSi0qkiFA=@lists.infradead.org
X-Gm-Message-State: APuU4Z+cZuI6I6FkimtObfPC8JXDV7/GH66yRLwDIHlYiUUdUd24dvGR
	b2fuB9GCFsF9kA+FiVX79Qwatji8SxwLmDCvZrFX/heNSfmYqVYTOSdCPtSIE71aLo8YW0r7nRZ
	VbhnBjkYeu46olLaIOkl/gfjNQ0KpWhiEIcNim7E1pW+FsqAJdjgybNW+p5MM1qCuKCxXdUPrzs
	Tsl6PpAzsrP8ic8Vdm6TqNDx/QOQI9pgirkASythRLHol3dMy/Xw==
X-Gm-Gg: AZFdTZelxmUHuXDnS39nXWxAURU2QWM9CFRFUIuKOjOoT5TjO/KqzNOo8zWY3c1CE9b
	ybSGDXxIw2iQLFvYdTGZ6F9by4+evNvEvBwDJ8nBA5IXUGSFvkhWXK9UAeSYTm8jUbdRBPd08dw
	DtGR3apc4B+WOnXLsnybGnDj43hTPOfdpPFKmZ+zR7suZnjvJInRXih61pwoYsTDSC1joee72NJ
	AvENTIZCpw6UvEq/Oi5QekAPRupwUQGUpF3tzxH+7PMVZoswU84vxJDwf4hghweceJrvT4+Agw=
X-Received: by 2002:a05:620a:17a4:b0:949:6574:f36a with SMTP id af79cd13be357-94ac2d4d0d3mr109860885a.38.1796758674722;
        Tue, 08 Dec 2026 11:37:54 -0800 (PST)
X-Received: by 2002:a05:620a:17a4:b0:949:6574:f36a with SMTP id
 af79cd13be357-94ac2d4d0d3mr109855885a.38.1796758674126; Tue, 08 Dec 2026
 11:37:54 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261208181717.710199-1-chaitanya.mgit@gmail.com>
In-Reply-To: <20261208181717.710199-1-chaitanya.mgit@gmail.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 20:37:43 +0100
X-Gm-Features: Aa3M54qeETAcHT2HaARgiMaEuSV1vj9ajOXPlPK0SbBDgN1Jqq1yRfCUxG_aUak
Message-ID: <CAFEp6-3iyxr8w2aY90o_kLwS=5nq=5YkTnLosW1C9L7p9WaWaQ@mail.gmail.com>
Subject: Re: [PATCH ath-next] wifi: ath10k: disconnect stations on every
 firmware restart
To: Chaitanya Tata <chaitanya.mgit@gmail.com>
Cc: Jeff Johnson <jjohnson@kernel.org>, linux-wireless@vger.kernel.org,
        ath10k@lists.infradead.org,
        Linus Torvalds <torvalds@linux-foundation.org>,
        Felix Fietkau <nbd@nbd.name>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: YhVAd2sKzj5tQHeL9-h1BFG0-AP9rv-N
X-Authority-Analysis: v=2.4 cv=QaTzLcbv c=1 sm=1 tr=0 ts=6b185c93 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=ZpdpYltYx_vBUK5n70dp:22 a=VwQbUJbxAAAA:8 a=Z4Rwk6OoAAAA:8 a=NEAV23lmAAAA:8
 a=pGLkceISAAAA:8 a=j__1CL7zAAAA:8 a=EUspDBNiAAAA:8 a=4Z97TOY0fPTAvG7S1G8A:9
 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22 a=HkZW87K1Qel5hWWM3VKY:22
 a=Io99mceB8cF6H2aLTP7N:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA3MSBTYWx0ZWRfXx8kTQtw43z3p
 MGuCevMmVMnq+94x3qhApUj/2BC00U9c0hn9qfVRTqaem7NpRZX8C8IauZTifw/mjXvTOgX1hU2
 9ZSGFlQ38cm90k186YzjdAQOHVx23ic=
X-Proofpoint-ORIG-GUID: YhVAd2sKzj5tQHeL9-h1BFG0-AP9rv-N
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA3MSBTYWx0ZWRfX+V9FbbmlqXQN
 5Y0qn2r7aIoIoB02Avu4pqp5Rd8v2G1fX9FWECFvYWASNxPZz0m9gksVIEl28jQF9TNiTvpogCh
 Myyd1XNByUkB1UWf0OInKoJaAv13FfqhYq3w0qnfomN5sEn525rGmeve72jEp9Zk2hMNlHLk+Mr
 NiA0SVJEPDibzf/UmyhA4pXfdYlothkdJB04Gv/TNuPCzPWXR+uTBsFWkCuH+P3I8WkIni7vUt/
 XFqb7Zlk6YKilQgT7g+Frx29y1bX+7Mw7V0a+0V4wIFF5KN2jBM4r8jmjbDAmc9JJPGIcyEW9FB
 8rvZK93t7ORCwkVeQw/BwyOVj9XGnaWRwiQ9p9coghKHowv94NZVUrbyiJkJs3d93mWg8ZA+Yc2
 AMBt7t47wiY/E4uie6ymPbha8KaFuIV0wsVSJmi2XrPq/FAhqE8Vy+Ysu4eScaaYkF8CZ0OLE+Z
 A67ofFgDHVTqpoT1g8w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_03,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 phishscore=0 bulkscore=0 suspectscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080071
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_113758_960751_27DBFB9F 
X-CRM114-Status: GOOD (  22.31  )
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
X-Spam-Status: No, score=-21.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 8, 2026 at 7:17=E2=80=AFPM Chaitanya Tata <chaitanya.mgit@gmail=
.com> wrote:
>
> From: Chaitanya Tata <chaitanya@dotstarsystems.com>
>
> The firmware assigns the 802.11 sequence numbers of the data frames a
> station sends and, outside raw mode, their CCMP/GCMP packet numbers.
> Both start over when the firmware restarts, but the AP still has the
> old values. Its block-ack reorder window drops the frames as out of
> date and its replay check drops them as replays, so the station looks
> connected while no data gets through until it reconnects or the
> pairwise key is rekeyed.
>
> Commit 2c3fc50591ff ("ath10k: Trigger sta disconnect on hardware
> restart") works around this by disconnecting station vdevs after a
> restart, but only on hardware with hw_restart_disconnect set: WCN3990,
> and since commit 13781efe819f ("ath10: set 'hw_restart_disconnect' for
> qca6174 hw3.2") QCA6174 hw3.2. Nothing about the problem is specific
> to those chips, and the PN reset has been confirmed as the cause in the
> discussion of the latter.
>
> Disconnect station vdevs after every successful restart and remove the
> hw_params flag. Other vdev types, AP included, are not affected.
>
> Suggested-by: Linus Torvalds <torvalds@linux-foundation.org>
> Link: https://lore.kernel.org/all/gmail-patch-mxdgikns.j83zarqvktvr@linux=
-foundation.org/
> Signed-off-by: Chaitanya Tata <chaitanya@dotstarsystems.com>.

The patch/explanation makes sense to me

Reviewed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>

> ---
> Compile-tested only (x86_64, W=3D1); I don't have ath10k hardware. The
> behaviour on WCN3990 and QCA6174 hw3.2 is unchanged. The problem and
> the AP side (mac80211 reorder window, replay check, block-ack
> renegotiation) are reproduced on mac80211_hwsim here:
> https://github.com/dotstar-systems/wifi-fw-restart-repro
>
> Based on ath-next, which doesn't have 13781efe819f yet. With it, the
> QCA6174 hw3.2 hunk in core.c removes "=3D true" instead of "=3D false".
>
>  drivers/net/wireless/ath/ath10k/core.c | 17 -----------------
>  drivers/net/wireless/ath/ath10k/hw.h   |  2 --
>  drivers/net/wireless/ath/ath10k/mac.c  | 13 ++++++++-----
>  3 files changed, 8 insertions(+), 24 deletions(-)
>
> diff --git a/drivers/net/wireless/ath/ath10k/core.c b/drivers/net/wireles=
s/ath/ath10k/core.c
> index 2010790459a3..2a7ca7109c8b 100644
> --- a/drivers/net/wireless/ath/ath10k/core.c
> +++ b/drivers/net/wireless/ath/ath10k/core.c
> @@ -100,7 +100,6 @@ static const struct ath10k_hw_params ath10k_hw_params=
_list[] =3D {
>                 .credit_size_workaround =3D false,
>                 .tx_stats_over_pktlog =3D true,
>                 .dynamic_sar_support =3D false,
> -               .hw_restart_disconnect =3D false,
>                 .use_fw_tx_credits =3D true,
>                 .delay_unmap_buffer =3D false,
>                 .mcast_frame_registration =3D false,
> @@ -141,7 +140,6 @@ static const struct ath10k_hw_params ath10k_hw_params=
_list[] =3D {
>                 .credit_size_workaround =3D false,
>                 .tx_stats_over_pktlog =3D true,
>                 .dynamic_sar_support =3D false,
> -               .hw_restart_disconnect =3D false,
>                 .use_fw_tx_credits =3D true,
>                 .delay_unmap_buffer =3D false,
>                 .mcast_frame_registration =3D false,
> @@ -183,7 +181,6 @@ static const struct ath10k_hw_params ath10k_hw_params=
_list[] =3D {
>                 .credit_size_workaround =3D false,
>                 .tx_stats_over_pktlog =3D false,
>                 .dynamic_sar_support =3D false,
> -               .hw_restart_disconnect =3D false,
>                 .use_fw_tx_credits =3D true,
>                 .delay_unmap_buffer =3D false,
>                 .mcast_frame_registration =3D false,
> @@ -220,7 +217,6 @@ static const struct ath10k_hw_params ath10k_hw_params=
_list[] =3D {
>                 .bmi_large_size_download =3D true,
>                 .supports_peer_stats_info =3D true,
>                 .dynamic_sar_support =3D true,
> -               .hw_restart_disconnect =3D false,
>                 .use_fw_tx_credits =3D true,
>                 .delay_unmap_buffer =3D false,
>                 .mcast_frame_registration =3D false,
> @@ -261,7 +257,6 @@ static const struct ath10k_hw_params ath10k_hw_params=
_list[] =3D {
>                 .credit_size_workaround =3D false,
>                 .tx_stats_over_pktlog =3D false,
>                 .dynamic_sar_support =3D false,
> -               .hw_restart_disconnect =3D false,
>                 .use_fw_tx_credits =3D true,
>                 .delay_unmap_buffer =3D false,
>                 .mcast_frame_registration =3D false,
> @@ -302,7 +297,6 @@ static const struct ath10k_hw_params ath10k_hw_params=
_list[] =3D {
>                 .credit_size_workaround =3D false,
>                 .tx_stats_over_pktlog =3D false,
>                 .dynamic_sar_support =3D false,
> -               .hw_restart_disconnect =3D false,
>                 .use_fw_tx_credits =3D true,
>                 .delay_unmap_buffer =3D false,
>                 .mcast_frame_registration =3D false,
> @@ -343,7 +337,6 @@ static const struct ath10k_hw_params ath10k_hw_params=
_list[] =3D {
>                 .credit_size_workaround =3D false,
>                 .tx_stats_over_pktlog =3D false,
>                 .dynamic_sar_support =3D false,
> -               .hw_restart_disconnect =3D false,
>                 .use_fw_tx_credits =3D true,
>                 .delay_unmap_buffer =3D false,
>                 .mcast_frame_registration =3D false,
> @@ -388,7 +381,6 @@ static const struct ath10k_hw_params ath10k_hw_params=
_list[] =3D {
>                 .tx_stats_over_pktlog =3D false,
>                 .supports_peer_stats_info =3D true,
>                 .dynamic_sar_support =3D true,
> -               .hw_restart_disconnect =3D false,
>                 .use_fw_tx_credits =3D true,
>                 .delay_unmap_buffer =3D false,
>                 .mcast_frame_registration =3D true,
> @@ -435,7 +427,6 @@ static const struct ath10k_hw_params ath10k_hw_params=
_list[] =3D {
>                 .credit_size_workaround =3D false,
>                 .tx_stats_over_pktlog =3D false,
>                 .dynamic_sar_support =3D false,
> -               .hw_restart_disconnect =3D false,
>                 .use_fw_tx_credits =3D true,
>                 .delay_unmap_buffer =3D false,
>                 .mcast_frame_registration =3D false,
> @@ -488,7 +479,6 @@ static const struct ath10k_hw_params ath10k_hw_params=
_list[] =3D {
>                 .credit_size_workaround =3D false,
>                 .tx_stats_over_pktlog =3D false,
>                 .dynamic_sar_support =3D false,
> -               .hw_restart_disconnect =3D false,
>                 .use_fw_tx_credits =3D true,
>                 .delay_unmap_buffer =3D false,
>                 .mcast_frame_registration =3D false,
> @@ -539,7 +529,6 @@ static const struct ath10k_hw_params ath10k_hw_params=
_list[] =3D {
>                 .credit_size_workaround =3D false,
>                 .tx_stats_over_pktlog =3D false,
>                 .dynamic_sar_support =3D false,
> -               .hw_restart_disconnect =3D false,
>                 .use_fw_tx_credits =3D true,
>                 .delay_unmap_buffer =3D false,
>                 .mcast_frame_registration =3D false,
> @@ -580,7 +569,6 @@ static const struct ath10k_hw_params ath10k_hw_params=
_list[] =3D {
>                 .credit_size_workaround =3D false,
>                 .tx_stats_over_pktlog =3D false,
>                 .dynamic_sar_support =3D false,
> -               .hw_restart_disconnect =3D false,
>                 .use_fw_tx_credits =3D true,
>                 .delay_unmap_buffer =3D false,
>                 .mcast_frame_registration =3D false,
> @@ -623,7 +611,6 @@ static const struct ath10k_hw_params ath10k_hw_params=
_list[] =3D {
>                 .credit_size_workaround =3D false,
>                 .tx_stats_over_pktlog =3D false,
>                 .dynamic_sar_support =3D false,
> -               .hw_restart_disconnect =3D false,
>                 .use_fw_tx_credits =3D true,
>                 .delay_unmap_buffer =3D false,
>                 .mcast_frame_registration =3D false,
> @@ -665,7 +652,6 @@ static const struct ath10k_hw_params ath10k_hw_params=
_list[] =3D {
>                 .credit_size_workaround =3D false,
>                 .tx_stats_over_pktlog =3D false,
>                 .dynamic_sar_support =3D false,
> -               .hw_restart_disconnect =3D false,
>                 .use_fw_tx_credits =3D true,
>                 .delay_unmap_buffer =3D false,
>                 .mcast_frame_registration =3D false,
> @@ -699,7 +685,6 @@ static const struct ath10k_hw_params ath10k_hw_params=
_list[] =3D {
>                 .uart_pin_workaround =3D true,
>                 .credit_size_workaround =3D true,
>                 .dynamic_sar_support =3D false,
> -               .hw_restart_disconnect =3D false,
>                 .use_fw_tx_credits =3D true,
>                 .delay_unmap_buffer =3D false,
>                 .mcast_frame_registration =3D false,
> @@ -747,7 +732,6 @@ static const struct ath10k_hw_params ath10k_hw_params=
_list[] =3D {
>                 .credit_size_workaround =3D false,
>                 .tx_stats_over_pktlog =3D false,
>                 .dynamic_sar_support =3D false,
> -               .hw_restart_disconnect =3D false,
>                 .use_fw_tx_credits =3D true,
>                 .delay_unmap_buffer =3D false,
>                 .mcast_frame_registration =3D false,
> @@ -784,7 +768,6 @@ static const struct ath10k_hw_params ath10k_hw_params=
_list[] =3D {
>                 .credit_size_workaround =3D false,
>                 .tx_stats_over_pktlog =3D false,
>                 .dynamic_sar_support =3D true,
> -               .hw_restart_disconnect =3D true,
>                 .use_fw_tx_credits =3D false,
>                 .delay_unmap_buffer =3D true,
>                 .mcast_frame_registration =3D false,
> diff --git a/drivers/net/wireless/ath/ath10k/hw.h b/drivers/net/wireless/=
ath/ath10k/hw.h
> index cd468b24bd33..91adb8bcdfa5 100644
> --- a/drivers/net/wireless/ath/ath10k/hw.h
> +++ b/drivers/net/wireless/ath/ath10k/hw.h
> @@ -630,8 +630,6 @@ struct ath10k_hw_params {
>
>         bool dynamic_sar_support;
>
> -       bool hw_restart_disconnect;
> -
>         bool use_fw_tx_credits;
>
>         bool delay_unmap_buffer;
> diff --git a/drivers/net/wireless/ath/ath10k/mac.c b/drivers/net/wireless=
/ath/ath10k/mac.c
> index 249d12216983..9501aa15fcea 100644
> --- a/drivers/net/wireless/ath/ath10k/mac.c
> +++ b/drivers/net/wireless/ath/ath10k/mac.c
> @@ -8173,11 +8173,14 @@ static void ath10k_reconfig_complete(struct ieee8=
0211_hw *hw,
>                 atomic_set(&ar->fail_cont_count, 0);
>                 atomic_set(&ar->pending_recovery, 0);
>
> -               if (ar->hw_params.hw_restart_disconnect) {
> -                       list_for_each_entry(arvif, &ar->arvifs, list) {
> -                               if (arvif->is_up && arvif->vdev_type =3D=
=3D WMI_VDEV_TYPE_STA)
> -                                       ieee80211_hw_restart_disconnect(a=
rvif->vif);
> -                               }
> +               /* The firmware sets the sequence numbers and, outside ra=
w
> +                * mode, the PN of the data frames it sends, and both sta=
rt
> +                * over when it restarts. The AP then drops those frames =
as
> +                * old or replayed, so make every connected station recon=
nect.
> +                */
> +               list_for_each_entry(arvif, &ar->arvifs, list) {
> +                       if (arvif->is_up && arvif->vdev_type =3D=3D WMI_V=
DEV_TYPE_STA)
> +                               ieee80211_hw_restart_disconnect(arvif->vi=
f);
>                 }
>         }
>
> --
> 2.43.0
>

