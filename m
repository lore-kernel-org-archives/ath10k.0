Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A7A2606A31A
	for <ath10k@archiver.kernel.org>; Wed, 23 Dec 2026 14:41:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lQykoEra;
	dkim=pass (2048-bit key, unprotected) header.d=email.cz header.i=@email.cz header.a=rsa-sha256 header.s=szn1 header.b=goPIKdGS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Mime-Version:In-Reply-To:References:Message-Id:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=aGUZUlIAhF5LGdiXsuJ8yypInAX0HE+Yt+LhoopykVc=; b=lQykoEraGzvHxI
	98OTGsoAhatTtfN6bLJyk3Ri+7fk6bengzX5oZ43MlK80a4E8v5RH8IMzv35X9u2XPdKPp95aYFyq
	FjBrmggwsmRJ4zqACtwnm4yNL4XX5nmErmP01GU46IwOAV+0UiUlWT+yLXyeSANzkVCc3AjNO+jjx
	sh+5/Ebk0XYn5SdgmMPsL82MFR7S4+MWWyIx3DSQvjbSUp50/5J/HBH3k+ZAJwaeMK2gkX5WXeCKK
	y8xP4PViiwqjNnfZz5mp5tqut5iwvmxSNOuU++F+ukr7EfG9+TMMx3HK28Br6aXiE8lSWLedzcV1N
	fesoHan2nAOHs1+Eyyfw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgNWw-0000000DfSi-1Mo4;
	Wed, 23 Dec 2026 14:41:26 +0000
Received: from mxc-2-990.seznam.cz ([2a02:598:64:8a00::1000:990])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgNWt-0000000DfRV-1jDO
	for ath10k@lists.infradead.org;
	Wed, 23 Dec 2026 14:41:25 +0000
Received: from email.seznam.cz
	by smtpc-mxc-76cf4df758-lb2qk
	(smtpc-mxc-76cf4df758-lb2qk [2a02:598:64:8a00::1000:990])
	id 67abe21e995f50b467256c06;
	Wed, 23 Dec 2026 15:40:42 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=email.cz; s=szn1;
	t=1798036842; bh=aGUZUlIAhF5LGdiXsuJ8yypInAX0HE+Yt+LhoopykVc=;
	h=From:To:Cc:Subject:Date:Message-Id:Mime-Version:Content-Type:
	 Content-Transfer-Encoding;
	b=goPIKdGShEXRW6xLneMSQUJG/JLByuxHqiCjUwPBEDfnXeDJbF/xoisBpH9J0k1zD
	 /kGugyOQlPm3AjKFWlgl2+q+ycc8vCp3mM77QcfYcuetbq57z/Ae6GRKk0saul7ofX
	 T4urkoPfPOeMWxC9pQXnU59Wt/r5DEUC9Vpledvh9QGnzxSJlWGJoZUZlMS5NTS/yr
	 C6NLOrrZpwdC0ni2z0RJJ5iJ+SVAQjdIE+E3TZczdgNHeXO6rrSELheNL11/RfxmB7
	 Gg23kgN7IVuA6iuBlhK12yJyTb6JwXbBslLhWe66GYuqt6bpMpQMqyndOWUen9/PWM
	 NRqNKoH7oYyXQ==
Received: from 184-143.ktuo.cz (184-143.ktuo.cz [82.144.143.184])
	by email.seznam.cz (szn-email-ebox-5.1.48) with HTTP;
	Wed, 23 Dec 2026 15:40:41 +0100 (CET)
From: "Tomas Paukrt" <tomaspaukrt@email.cz>
To: "Loic Poulain" <loic.poulain@oss.qualcomm.com>
Cc: <jjohnson@kernel.org>,
	<linux-wireless@vger.kernel.org>,
	<ath10k@lists.infradead.org>,
	<a.bondar@8devices.com>,
	<felix@kaechele.ca>,
	<david@ixit.cz>
Subject: =?utf-8?q?Re=3A_=5BPATCH_ath-next_v2_1/5=5D_wifi=3A_ath10k=3A_com?=
	=?utf-8?q?plete_key_installation_on_WMI_event?=
Date: Wed, 23 Dec 2026 15:40:41 +0100 (CET)
Message-Id: <Uj.Zsud.7cHwpKQIM7J.1hAzrf@seznam.cz>
References: <20261215204826.32040-1-tomaspaukrt@email.cz>
	<20261215204826.32040-2-tomaspaukrt@email.cz>
	<CAFEp6-2bcpvcEBTO9u=jW8eN9OJRKfQM3fB05UDDzPPJDH-rjA@mail.gmail.com>
In-Reply-To: <CAFEp6-2bcpvcEBTO9u=jW8eN9OJRKfQM3fB05UDDzPPJDH-rjA@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (szn-mime-2.2.28)
X-Mailer: szn-email-ebox-5.1.48
Content-Type: text/plain;
	charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_064124_162536_2AE14712 
X-CRM114-Status: UNSURE (   6.08  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Loic,

> Is there any reason not to move the completion entirely to this event?=

> Or are we being cautious here because some firmware/hardware might not=

> generate it?

The HTT completion is still needed. The 10.x firmware branch, used by AP=

chips like QCA988X or QCA9984, does not have this event in ath10k, so
every key installation would time out there.

> Can make the naming a bit more clear like: has_wmi_key_complete.

Sure, I will rename it in v3.

> Add a short comment explaining that this preserves the legacy behavior=

> of completing the key installation here when the firmware does not
> support the dedicated completion event.

I will add it.

Regards,

Tomas


