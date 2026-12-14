Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7029606A331
	for <ath10k@archiver.kernel.org>; Mon, 14 Dec 2026 15:50:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hm/J/Jto;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M5K7YYtD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=+QLefJVl4SGFPB3JYZn1izqpjLxYsrHxQpaixRozUZM=; b=hm/J/JtoMBL5oWvKV11E1xWUCA
	P51kZfFd7W9AhTD0NwkkA/PZ+ds10rht8UMcQrnJmZQdpH3exW2X5XPxXX8XuYwLaAkGqWUJvGMNb
	hDWu7JS/KaQa7b47TW45hcWvVaCDaNTlseMjtRqpQVzj3r86AuYBNk5fxDRbYg6av+GppLcDgZ5uP
	JVMipMUh2zl+jDc+H0kixGzpc2erSAaMuECZAsO47rkNHDcJWNocH7ypC5S8bnG9HonGZX5L3rsqo
	+CPPBJnHyzhTBm5OAcjdeqb3fS8B0QvNJICVyC9u4AnF2SNkUaJFK6SgjRlPdO8p+jXznYiXQveW3
	kebKgnMA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd8KF-000000086td-0di1;
	Mon, 14 Dec 2026 15:50:55 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd8KD-000000086tU-261m
	for ath10k@lists.infradead.org;
	Mon, 14 Dec 2026 15:50:53 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 07CE944232;
	Mon, 14 Dec 2026 15:50:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E5B51F01566;
	Mon, 14 Dec 2026 15:50:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797263452;
	bh=+QLefJVl4SGFPB3JYZn1izqpjLxYsrHxQpaixRozUZM=;
	h=Date:From:To:Cc:Subject;
	b=M5K7YYtDgVWDSokOfM8BXHhi62jf7RNBGffCfIv4dyE3wa1jnONrEzLynqWmArXLI
	 bnupArFJNIjO/9egEWWnfEoVqAQZjmnPwA7v11vNr7id+p6mnzc6NrZeUDl1FkmUKl
	 uZpA9LO45R/KtkQ6DJ5bi1/R3pYsp2odBGeOOgR/e9RO8j3EH7Ag4dKiCmy+kZ98MC
	 OCV1MuoUJsPu0L82Me/5ntmAuu+3lFC9YRYdaWlu5dmUKDa/eW3IWamez7Do9zphKa
	 ZIOPHyTNXAwZfmibI1oHVI8/6f8uZrCidmJolI7Gm4NGH4o4nyMouVjw4rrRgx21+C
	 b4bI3hvw5endA==
Date: Mon, 14 Dec 2026 15:50:48 +0000
From: Mark Brown <broonie@kernel.org>
To: Jeff Johnson <jjohnson@kernel.org>,
	Ath10k List <ath10k@lists.infradead.org>
Cc: Chaitanya Tata <chaitanya@dotstarsystems.com>,
	Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
	Linus Torvalds <torvalds@linux-foundation.org>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>
Subject: linux-next: manual merge of the ath-next tree with the origin tree
Message-ID: <ayAQWAuyw-oFl4Us@sirena.org.uk>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="O8Xv/aFUVXB+2gXM"
Content-Disposition: inline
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--O8Xv/aFUVXB+2gXM
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi all,

Today's linux-next merge of the ath-next tree got a conflict in:

  drivers/net/wireless/ath/ath10k/core.c

between commit:

  13781efe819fd ("ath10: set 'hw_restart_disconnect' for qca6174 hw3.2")

=66rom the origin tree and commit:

  eff7ba2cb5fbe ("wifi: ath10k: disconnect stations on every firmware resta=
rt")

=66rom the ath-next tree.

I fixed it up (see below) and can carry the fix as necessary. This
is now fixed as far as linux-next is concerned, but any non trivial
conflicts should be mentioned to your upstream maintainer when your tree
is submitted for merging.  You may also want to consider cooperating
with the maintainer of the conflicting tree to minimise any particularly
complex conflicts.

diff --combined drivers/net/wireless/ath/ath10k/core.c
index 1eb85e9edfe6e,2a7ca7109c8b7..0000000000000
--- a/drivers/net/wireless/ath/ath10k/core.c
+++ b/drivers/net/wireless/ath/ath10k/core.c
@@@ -100,7 -100,6 +100,6 @@@ static const struct ath10k_hw_params at
  		.credit_size_workaround =3D false,
  		.tx_stats_over_pktlog =3D true,
  		.dynamic_sar_support =3D false,
- 		.hw_restart_disconnect =3D false,
  		.use_fw_tx_credits =3D true,
  		.delay_unmap_buffer =3D false,
  		.mcast_frame_registration =3D false,
@@@ -141,7 -140,6 +140,6 @@@
  		.credit_size_workaround =3D false,
  		.tx_stats_over_pktlog =3D true,
  		.dynamic_sar_support =3D false,
- 		.hw_restart_disconnect =3D false,
  		.use_fw_tx_credits =3D true,
  		.delay_unmap_buffer =3D false,
  		.mcast_frame_registration =3D false,
@@@ -183,7 -181,6 +181,6 @@@
  		.credit_size_workaround =3D false,
  		.tx_stats_over_pktlog =3D false,
  		.dynamic_sar_support =3D false,
- 		.hw_restart_disconnect =3D false,
  		.use_fw_tx_credits =3D true,
  		.delay_unmap_buffer =3D false,
  		.mcast_frame_registration =3D false,
@@@ -220,7 -217,6 +217,6 @@@
  		.bmi_large_size_download =3D true,
  		.supports_peer_stats_info =3D true,
  		.dynamic_sar_support =3D true,
- 		.hw_restart_disconnect =3D false,
  		.use_fw_tx_credits =3D true,
  		.delay_unmap_buffer =3D false,
  		.mcast_frame_registration =3D false,
@@@ -261,7 -257,6 +257,6 @@@
  		.credit_size_workaround =3D false,
  		.tx_stats_over_pktlog =3D false,
  		.dynamic_sar_support =3D false,
- 		.hw_restart_disconnect =3D false,
  		.use_fw_tx_credits =3D true,
  		.delay_unmap_buffer =3D false,
  		.mcast_frame_registration =3D false,
@@@ -302,7 -297,6 +297,6 @@@
  		.credit_size_workaround =3D false,
  		.tx_stats_over_pktlog =3D false,
  		.dynamic_sar_support =3D false,
- 		.hw_restart_disconnect =3D false,
  		.use_fw_tx_credits =3D true,
  		.delay_unmap_buffer =3D false,
  		.mcast_frame_registration =3D false,
@@@ -343,7 -337,6 +337,6 @@@
  		.credit_size_workaround =3D false,
  		.tx_stats_over_pktlog =3D false,
  		.dynamic_sar_support =3D false,
- 		.hw_restart_disconnect =3D false,
  		.use_fw_tx_credits =3D true,
  		.delay_unmap_buffer =3D false,
  		.mcast_frame_registration =3D false,
@@@ -388,7 -381,6 +381,6 @@@
  		.tx_stats_over_pktlog =3D false,
  		.supports_peer_stats_info =3D true,
  		.dynamic_sar_support =3D true,
- 		.hw_restart_disconnect =3D true,
  		.use_fw_tx_credits =3D true,
  		.delay_unmap_buffer =3D false,
  		.mcast_frame_registration =3D true,
@@@ -435,7 -427,6 +427,6 @@@
  		.credit_size_workaround =3D false,
  		.tx_stats_over_pktlog =3D false,
  		.dynamic_sar_support =3D false,
- 		.hw_restart_disconnect =3D false,
  		.use_fw_tx_credits =3D true,
  		.delay_unmap_buffer =3D false,
  		.mcast_frame_registration =3D false,
@@@ -488,7 -479,6 +479,6 @@@
  		.credit_size_workaround =3D false,
  		.tx_stats_over_pktlog =3D false,
  		.dynamic_sar_support =3D false,
- 		.hw_restart_disconnect =3D false,
  		.use_fw_tx_credits =3D true,
  		.delay_unmap_buffer =3D false,
  		.mcast_frame_registration =3D false,
@@@ -539,7 -529,6 +529,6 @@@
  		.credit_size_workaround =3D false,
  		.tx_stats_over_pktlog =3D false,
  		.dynamic_sar_support =3D false,
- 		.hw_restart_disconnect =3D false,
  		.use_fw_tx_credits =3D true,
  		.delay_unmap_buffer =3D false,
  		.mcast_frame_registration =3D false,
@@@ -580,7 -569,6 +569,6 @@@
  		.credit_size_workaround =3D false,
  		.tx_stats_over_pktlog =3D false,
  		.dynamic_sar_support =3D false,
- 		.hw_restart_disconnect =3D false,
  		.use_fw_tx_credits =3D true,
  		.delay_unmap_buffer =3D false,
  		.mcast_frame_registration =3D false,
@@@ -623,7 -611,6 +611,6 @@@
  		.credit_size_workaround =3D false,
  		.tx_stats_over_pktlog =3D false,
  		.dynamic_sar_support =3D false,
- 		.hw_restart_disconnect =3D false,
  		.use_fw_tx_credits =3D true,
  		.delay_unmap_buffer =3D false,
  		.mcast_frame_registration =3D false,
@@@ -665,7 -652,6 +652,6 @@@
  		.credit_size_workaround =3D false,
  		.tx_stats_over_pktlog =3D false,
  		.dynamic_sar_support =3D false,
- 		.hw_restart_disconnect =3D false,
  		.use_fw_tx_credits =3D true,
  		.delay_unmap_buffer =3D false,
  		.mcast_frame_registration =3D false,
@@@ -699,7 -685,6 +685,6 @@@
  		.uart_pin_workaround =3D true,
  		.credit_size_workaround =3D true,
  		.dynamic_sar_support =3D false,
- 		.hw_restart_disconnect =3D false,
  		.use_fw_tx_credits =3D true,
  		.delay_unmap_buffer =3D false,
  		.mcast_frame_registration =3D false,
@@@ -747,7 -732,6 +732,6 @@@
  		.credit_size_workaround =3D false,
  		.tx_stats_over_pktlog =3D false,
  		.dynamic_sar_support =3D false,
- 		.hw_restart_disconnect =3D false,
  		.use_fw_tx_credits =3D true,
  		.delay_unmap_buffer =3D false,
  		.mcast_frame_registration =3D false,
@@@ -784,7 -768,6 +768,6 @@@
  		.credit_size_workaround =3D false,
  		.tx_stats_over_pktlog =3D false,
  		.dynamic_sar_support =3D true,
- 		.hw_restart_disconnect =3D true,
  		.use_fw_tx_credits =3D false,
  		.delay_unmap_buffer =3D true,
  		.mcast_frame_registration =3D false,
@@@ -3027,6 -3010,7 +3010,6 @@@ int ath10k_core_start(struct ath10k *ar
  	clear_bit(ATH10K_FLAG_CRASH_FLUSH, &ar->dev_flags);
 =20
  	ar->running_fw =3D fw;
 -	ar->thermal.broken =3D false;
 =20
  	if (!test_bit(ATH10K_FW_FEATURE_NON_BMI,
  		      ar->running_fw->fw_file.fw_features)) {

--O8Xv/aFUVXB+2gXM
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsgEFgACgkQJNaLcl1U
h9DVGAf8C0UGjxZbcF1M/C0a6uMtG4ZVvFVeXgsDKKsH4j7u6CWePQ5blerdfYdu
0RPUlbP+wUpdFjg+Erxi8smjQP/TAvlVcKSIwldcWVEAq9KQLTV163vmh7Btjd8G
QSJ78bnsrj+pXohYOFBq4iJH6vtz5/IsFw1uU/7/DSRgJLt4RSZ9wGef3svH5jz2
EnY9UL/yRZUN7KMnxaa2ShFHES2Xy3zIsbZwG3WSZ2TPsg4LQwXjlgGYRGG80sM7
+LJSTMYJXAYFM2yMmqlxeFnf3lopJxY7PukMllfdDePbBVBbgV8Gco7ln1XUiOiS
+Mgur+JW6n0UPb7Ktx1j2JibfXmKzA==
=Pci6
-----END PGP SIGNATURE-----

--O8Xv/aFUVXB+2gXM--

