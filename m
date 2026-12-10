Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796873765;
	b=sF8TlFFFqNGnxjfGFYY3IouMcygRNKmWxhwbvYbp2HgpjBOs7xdZvnnRLILBS+QoKi2d
	 PjanjqKaUwTsFnQCa+PvklG5S5TGNOOh6dasGeo7csqj9f3MZ5RaNQB4JcPWloImZFqNb
	 y9b0PewZhcKrSUxxhXuaz5/z6FE0qEz/5JNlo4viTIAuxXDDegitak/YTft9MaU4An4oY
	 ssy8QT/XfQeuhEhKgqLJHmCsoaTc7OlJtFcHL5COtEl2lUp2l9QE8o30MhP3X/DzyhH2l
	 /HbQWaDX2PNOqBOtckBBrySYT+ai4Ohi7kygwX1SopAruvvP7+3Uxp6/Wrucu/FpNDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796873765;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=x52Jyohger0PXHLresOcHkakGeB/ojX2ER0yL8inUzU=;
	b=ElPkEYTqXfuMCm50Rol1gAkai7nwZvHqh0R8gAWRwf4vHyGMAjV6PgzuTSbiNzIz6pvm
	 LdQRn2xK6Ydk2DC43TYUFYIoz9Be4Xn/PjHyIGop7gMuTYxbaelDxzUZVDZhTqBkfoLxs
	 EtwwEMPIhqeu4s776mveZq2Gwm6viN2BMSQ/c3D6UkOCWCo78tdtjveZ/Z0Zm+qesBu1e
	 yFWU/FUfYrRMcebas+2rj14r51Ve2o3QcjZT9V2w1/Vdph8tW13vg5DGEQkDGzMdeEuoB
	 UlCBO/WOFVyWEr9y2HVtKKyy21kNn9krEXxaoyg3hSbRSW6ceXWcQPu3hsdu03LPaNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hkv9g6+M;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61990606A31A
	for <ntb@lists.linux.dev>; Thu, 10 Dec 2026 03:36:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hkv9g6+M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D98101F0092B;
	Thu, 10 Dec 2026 03:36:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796873765;
	bh=x52Jyohger0PXHLresOcHkakGeB/ojX2ER0yL8inUzU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hkv9g6+MpG4O5ixSeIvzQC8WrcGkPrKZfVRBehYXEI/3Aulq7OpYkuSKjfJPsRjnl
	 cuauRS4Awakg3YF6EpnfXd3t31mJf3pM2K6TO/JKFM8YMtxbVEHuB+4bjoL4tzvlzu
	 SQ/R5usuoaygyY7GrrtGVDaqyICx3iKyawkM6KpgaUbA1Oil206oK/cfjmDN6EgT3w
	 mbL0z8PMnd9/xLqSt+XX/shZvyLZitCNjp52g6wCL+xa+ymsYZdeUmSiPHER9z5Yu0
	 5kSD8o2Mt30ZkkpIg3ZAdVbUvq5L4pl1WgtYnCs0SMqCBGlnoDpQ37eqzKlvMX+Kpp
	 cQb867vUTmDEw==
Message-ID: <sashiko-outbox-260090@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/3] NTB: ntb_transport: Check that the peer still
 holds our link info
Reply-To: sashiko-reviews@lists.linux.dev
To: "Oguzhan KAYNAK" <kaynak.oguzhan0@gmail.com>
Cc: ntb@lists.linux.dev
In-Reply-To: <20261210031104.2544-3-kaynak.oguzhan0@gmail.com>
References: <20261210031104.2544-1-kaynak.oguzhan0@gmail.com>
 <20261210031104.2544-3-kaynak.oguzhan0@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: ntb@lists.linux.dev
List-Id: <ntb.lists.linux.dev>
List-Post: <mailto:ntb@lists.linux.dev>
List-Help: <mailto:ntb+help@lists.linux.dev>
List-Subscribe: <mailto:ntb+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntb+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntb+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 03:36:04 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ntb: periodic peer_spad_read() ignores ntb_spad_is_unsafe()
  erratum
- [Medium] ntb: ntb_transport_event_callback() races with
  ntb_transport_link_work()
--

commit d99a0437e15d4f92d80f8c32be29708f4ad9d246
Author: Dave Jiang <dave.jiang@intel.com>

NTB: ntb_transport: Check that the peer still holds our link info

This commit periodically re-checks the peer's VERSION scratchpad once a
second while the link is up so that a late link-down clear on the peer
triggers a fresh handshake.  It also probes during setup whether peer
scratchpad readback works and skips the check when it does not.

> diff --git a/drivers/ntb/ntb_transport.c b/drivers/ntb/ntb_transport.c
> index 40d1fdf36aab2..8ee52dcc10181 100644
> --- a/drivers/ntb/ntb_transport.c
> +++ b/drivers/ntb/ntb_transport.c

[ ... ]

> @@ -1097,15 +1101,21 @@ static void ntb_transport_link_work(struct work_s=
truct *work)
>  		return;
> =20
>  	/*
> -	 * An event while the link is up. We may have missed a link-down the
> -	 * peer saw: it then cleared its scratchpads, including the VERSION we
> -	 * wrote, and waits for us to write them again. Otherwise leave the
> -	 * live link alone.
> +	 * An event or the periodic check while the link is up. The peer
> +	 * clears its scratchpads, including the VERSION we wrote, only when
> +	 * it starts a new handshake: on a link-down we may have missed, or
> +	 * one it saw later than we did, after it had already read our info.
> +	 * It then waits for us to write ours again. Otherwise leave the live
> +	 * link alone and check again later.
>  	 */
>  	if (atomic_read(&nt->link_is_up)) {
> -		if (ntb_peer_spad_read(ndev, PIDX, VERSION) =3D=3D
> -		    NTB_TRANSPORT_VERSION)
> +		if (!nt->peer_check ||
> +		    ntb_peer_spad_read(ndev, PIDX, VERSION) =3D=3D
> +		    NTB_TRANSPORT_VERSION) {
> +			schedule_delayed_work(&nt->link_work,
> +					      msecs_to_jiffies(NTB_LINK_CHECK_MS));
>  			return;
> +		}
>  		dev_info(&pdev->dev, "peer reset the link, setting it up again\n");
>  		ntb_transport_link_teardown(nt);

[Severity: Medium]
Can ntb_transport_event_callback() race with ntb_transport_link_work() duri=
ng
a link bounce and tear down a newly established link?

ntb_link_event() serializes ntb_transport_event_callback() only with
ntb->ctx_lock, whereas ntb_transport_link_work() holds only
nt->link_event_lock.  With link_work now rescheduled periodically while the
link is up, a link-down callback can overlap with link_work on another CPU:

CPU0                                 CPU1
ntb_transport_event_callback()       ntb_transport_link_work()
  ntb_link_is_up() !=3D 1                mutex_lock(&nt->link_event_lock)
  ntb_transport_clear_spads()          test_and_clear_bit(NT_LINK_DOWN) =3D=
=3D 0
  ... (link comes back up) ...         ntb_link_is_up() =3D=3D 1
                                       ... (completes handshake) ...
                                       atomic_set_release(&nt->link_is_up, =
1)
  set_bit(NT_LINK_DOWN, ...)
  mod_delayed_work(..., 0)
                                     ntb_transport_link_work()
                                       test_and_clear_bit(NT_LINK_DOWN) =3D=
=3D 1
                                       ntb_transport_link_teardown(nt)
                                         <-- tears down newly live link

ntb_transport_link_teardown() frees the inbound MWs and resets local QP ring
indices and counters without clearing local VERSION or QP_LINKS.  link_work
then re-reads the peer's scratchpads and brings QPs back up with zeroed
counters while the peer never sees VERSION cleared, desynchronizing the end=
s.

If ntb_transport_clear_spads() instead runs while CPU1 is mid-handshake
reading peer MW sizes, zeroing MW0_SZ_HIGH or MW0_SZ_LOW can also make
ntb_set_mw() return -EINVAL and bail out permanently.

[ ... ]

> @@ -1152,6 +1162,14 @@ static void ntb_transport_link_work(struct work_st=
ruct *work)
> =20
>  	ntb_peer_spad_write(ndev, PIDX, VERSION, NTB_TRANSPORT_VERSION);
> =20
> +	/*
> +	 * The live-link check needs a peer scratchpad read that returns what
> +	 * we wrote. Without one, a check would tear down a healthy link.
> +	 */
> +	nt->peer_check =3D ndev->ops->peer_spad_read &&
> +			 ntb_peer_spad_read(ndev, PIDX, VERSION) =3D=3D
> +			 NTB_TRANSPORT_VERSION;

[Severity: Medium]
Should nt->peer_check also be gated on !ntb_spad_is_unsafe(ndev)?

On Intel Xeon IVT, HSX, and BDX NTB devices, xeon_init_dev() sets
NTB_HWERR_SB01BASE_LOCKUP and ndev_reset_unsafe_flags() advertises
NTB_UNSAFE_SPAD because accessing any register in SB01BASE while bidirectio=
nal
traffic crosses the NTB can lock up the hardware.

This setup-time readback succeeds while traffic is idle, setting
nt->peer_check to true.  ntb_transport_link_work() then issues a non-posted
ntb_peer_spad_read() to peer SB01BASE every second during live bidirectional
traffic, risking a hardware lockup even when use_msi=3D1 avoids SB01BASE DB=
s.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210031104.2544=
-1-kaynak.oguzhan0@gmail.com?part=3D2
