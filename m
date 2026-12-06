Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796542359;
	b=oc2CR1k0JHUOc3ST0CPZcnFL70ngrkwY3mnoYFZhiSoWjPfn3BaAiHcxNS0QI9Pu9ihy
	 Eoi2lSbsZZwiRUJuklR6hGyO+0iOgeTEkqIa2BzMkDtYmlHsY8iA3T/x5FnxFg1Di9/j/
	 LXxxI54vP9GYA3GXvpDCZez8AthOjpaOX1OLTedf7a4Zso+aeh7ughKKRofvyusRg4It/
	 nK62hqV28C/PPD1sfNNWR7uJqvX7UjNvEVATNZv/KTM3I7+eZ26C3j/oAjY5Q9ix5FMmF
	 y1adIumWJ5T+86Ds9Gc7Xv2azNrjhAGKPfPVfTUr3efmqw/TH4n3H4ffQEGjrMjFfyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796542359;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=3+x5WoEyOhpqWNpUkS95YtvOQjKEFi8ML19UnOqowoU=;
	b=JbfFaMDwgOnvLuTlsxEYu3jCTubqwfW1AnmV4oXvMb38xMebJRN1HreEo3MacifEQ9Fh
	 iHimRjQ0ubWatVYO/SM2pjCkNxR7WwJr8KvRJW6ilf/jX1pcPAWYgVl02H0qQWmfkzHQD
	 MC+1pXvjnAD0+MOiel9mlCWYMDpvEkvLGYepQlBEMRQsTREYeR4ieXAZ8y9gSpOCcgl/b
	 reJRsPFOcIkz5Y9AgeHB89T1Pg/aIe8Um8odnifyvjKxi+X8g0XWTkaxu9XN3Yql2GMDN
	 xhzP6zWwaQWIHP1SQoAH/gKcQF82zfbYy431XHkuLHPXMWkAAyUlbjCrKpJcixfU04w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TyacpBlI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7029606A31F
	for <ntb@lists.linux.dev>; Sun,  6 Dec 2026 07:32:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TyacpBlI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 21B491F0092B;
	Sun,  6 Dec 2026 07:32:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796542359;
	bh=3+x5WoEyOhpqWNpUkS95YtvOQjKEFi8ML19UnOqowoU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TyacpBlINl9oBjJ327qcq+QLVCyYz1c0EuiCDDd4fE459sdjCmPMbm9HX/kpjEmrW
	 TgPWIxaJK6Dmmyq+MxHncgGovweWVnSIz2F067A94vdNa/e6VGsdmkrrtM84UzdlAE
	 W6h3adGBhanWel7PwVas05Ep4mPN5Cssybjxjq1S0Vd4HeXa3hiLbluOXMcW2XfHy2
	 HRnRt9HQwpFXvCg6gqYSM9xhIbBquptSZ8MhLCSepCXCOBfZcD4U9UXqSwpMX9ToaQ
	 OpuRXIqEv18RVFyjAIfkgOaPlb3uJekMrqurEoyZo1A8ld7ZVTk3NIJyUovU7BHRpR
	 Wn90XvnwSCILA==
Message-ID: <sashiko-outbox-252246@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 2/3] NTB: ntb_transport: Retry link setup on a zero
 peer MW size
Reply-To: sashiko-reviews@lists.linux.dev
To: "Oguzhan KAYNAK" <kaynak.oguzhan0@gmail.com>
Cc: ntb@lists.linux.dev
In-Reply-To: <20261206070959.8519-3-kaynak.oguzhan0@gmail.com>
References: <20261206070959.8519-1-kaynak.oguzhan0@gmail.com>
 <20261206070959.8519-3-kaynak.oguzhan0@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 07:32:38 +0000
X-Mailing-List: ntb@lists.linux.dev
List-Id: <ntb.lists.linux.dev>
List-Post: <mailto:ntb@lists.linux.dev>
List-Help: <mailto:ntb+help@lists.linux.dev>
List-Subscribe: <mailto:ntb+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntb+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntb+owner@lists.linux.dev>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ntb: link setup livelock in ntb_transport_link_work() on zero
  peer MW size
- [Low] ntb: ntb_transport_link_work() leaves VERSION set on zero MW
  size retry
--

commit a8fba74b998be95cc0493ee4cdfa68d6dd40c92d
Author: Oguzhan KAYNAK <kaynak.oguzhan0@gmail.com>

NTB: ntb_transport: Retry link setup on a zero peer MW size

This commit makes ntb_transport_link_work() retry link setup when a peer's
memory window size scratchpad reads as zero instead of passing zero to
ntb_set_mw() and aborting.

> diff --git a/drivers/ntb/ntb_transport.c b/drivers/ntb/ntb_transport.c
> index 31c214d147c4c..478f2f6a399f5 100644
> --- a/drivers/ntb/ntb_transport.c
> +++ b/drivers/ntb/ntb_transport.c
> @@ -1172,6 +1172,14 @@ static void ntb_transport_link_work(struct work_st=
ruct *work)
> =20
>  		dev_dbg(&pdev->dev, "Remote MW%d size =3D %#llx\n", i, val64);
> =20
> +		/*
> +		 * A zero size is not a failure: a link cleanup on our side
> +		 * cleared the scratchpads while the peer was writing them.
> +		 * Retry; the peer writes them again on its next try.
> +		 */
> +		if (!val64)
> +			goto out;
> +
>  		rc =3D ntb_set_mw(nt, i, val64);
>  		if (rc)
>  			goto out1;

[Severity: Medium]
Can this retry livelock forever if the peer has already brought its side of
the link up?

ntb_transport_link_work() writes all local scratchpads including VERSION to
the peer before reading its own.  During a link bounce, a local cleanup can
zero MW0_SZ_HIGH/LOW after the peer writes them, while local link_work still
publishes valid scratchpads to the peer:

Host A                              Host B
ntb_transport_link_cleanup()        ntb_transport_link_work()
  clear VERSION..NUM_MWS            write A's MW0_SZ_HIGH/LOW
  clear MW0_SZ_HIGH/LOW
  schedule link_work
ntb_transport_link_work()
  write B's MW0_SZ..VERSION         write A's NUM_MWS, NUM_QPS, VERSION
                                    read B's scratchpads (valid)
                                    link_is_up =3D true; return
  read A's VERSION..NUM_MWS
  read A's MW0_SZ =3D=3D 0
  goto out  <-- retries every 10 ms forever

Once Host B sets link_is_up to true, it returns early from
ntb_transport_link_work() and will never rewrite Host A's MW size
scratchpads.  Host A then retries every 10 ms rewriting peer scratchpads
over MMIO while the transport link never comes up.

[Severity: Low]
Does jumping to out without clearing the local VERSION scratchpad allow a
subsequent retry to read a torn 64-bit MW size?

VERSION acts as a publication barrier for the two 32-bit writes to
MW0_SZ_HIGH and MW0_SZ_LOW.  With VERSION left set, a later retry landing
between those two writes on a peer with a > 4 GiB MW whose lower 32 bits are
non-zero reads a non-zero truncated size ((u64)upper << 32).

Passing that torn size to ntb_set_mw() either fails and aborts link_work, or
if the allocation succeeds, causes ntb_transport_setup_qp_mw() to cast
mw->xlat_size to unsigned int (yielding 0) and underflow rx_size.  Clearing
local VERSION before jumping to out avoids reading a half-written size.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206070959.8519=
-1-kaynak.oguzhan0@gmail.com?part=3D2
