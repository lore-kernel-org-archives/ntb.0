Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796873384;
	b=C6GHx6V+u5SucD82jbWO1LU8csPhnm2aIsOUh0XrJj/cQZC1yYBit3pXVpxd626ywdEY
	 beiu0lEyMChVTh8LTwo9D7pyXns1jO8R/rIQu/Pg6W6aQbt/gNBg2ToFIeJhSJ8f2TAHX
	 eqBv495mFW4tPqOSbAIQmaVVD19+JYGyH+yLz9IixaIr/FQEzEEZCF78iwajysCyDQrjf
	 ZM2iDq2TkI6wOzUQeXbt30wwD0kttXovmEVJtZtKgXArfXA3iDXRNPRsiaytKG09Tvu+E
	 LaHrXg/neDWiVX3SfpxiUW0pCNbqDFl3We8zn6zZyEDYOyCO5f4VHVImWogkDgkzczQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796873384;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DNbai1vQI5kOxmnnZ2WlDVr16Cl4jjKX/q9nCXL3C+Y=;
	b=c1WiQ04o3n4DXQJwiY0bF3oDCRdGLS/7R0OMGOkSzY6Bju//+rNXlFF3HWwcrRahhDOD
	 s+cCLpGKyO6ygaLfyWbbdrlbUsQsgQrmdgjDi+xr/ZhZ0/Tj/GYZjKQHZj6nQeU1ZFoER
	 r0m/OU7kJk/RO8XxsQ2bq9OtAudGuVKWVV+0aovVincV8o+IBKc+3CdJ12mgjdYrU5iaG
	 MV6QfwtflOw51uWu9G+1TiTIMBYzRzCAbVjeUAuDuwqLLkCTPbrh15o5JcwJ6A+yD023w
	 l20niEphnyEbnAF8JwqUlM/Z6NeA5tEjL/WgqsHk8QC4cWg53rui6IHFBUAkbHJJSYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oYHsyT05;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31B7A606A31A
	for <ntb@lists.linux.dev>; Thu, 10 Dec 2026 03:29:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oYHsyT05
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A29AF1F00936;
	Thu, 10 Dec 2026 03:29:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796873383;
	bh=DNbai1vQI5kOxmnnZ2WlDVr16Cl4jjKX/q9nCXL3C+Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oYHsyT05/fxlDeEGQasLAhQXdp3DoQwen6RIkwN1dhoTjDd7t7UQgJPI+63zbWHT7
	 FIneU3cdbSbN8pF6NwryT5amlp5PKcV6vXJ+05mB80nwVVL2qbgnEUX7k8dYaLGENx
	 VIc/2B/DvOpJgZbZhYx/2x3ffQhxSNcWnU96qT68E6ZUNBmA1EPjbS5FW8Zs56KaXm
	 1qoXikxHgFD4f5YnZbJAI9T4EzjCXctmMyOU9zMLUbU4gxYGYsQKkNwV8RDe1vvFIx
	 nToiwmZjXEoMlPbsEMitJCOyu1RD6ozWDItUy7iKc3uSd5NGQTITcfb2aXEbtwV3LW
	 GNi7O6lrd7ZXg==
Message-ID: <sashiko-outbox-260076@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/3] NTB: ntb_transport: Do not turn the peer check
 off on one mismatch
Reply-To: sashiko-reviews@lists.linux.dev
To: "Oguzhan KAYNAK" <kaynak.oguzhan0@gmail.com>
Cc: ntb@lists.linux.dev
In-Reply-To: <20261210031104.2544-4-kaynak.oguzhan0@gmail.com>
References: <20261210031104.2544-1-kaynak.oguzhan0@gmail.com>
 <20261210031104.2544-4-kaynak.oguzhan0@gmail.com>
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
Date: Thu, 10 Dec 2026 03:29:43 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ntb: ntb_transport_link_work() leaves stale peer_check_tries
  on exit
--

commit b58f4b2abcfb029a54923c78a9010358146ac309
Author: Oguzhan KAYNAK <kaynak.oguzhan0@gmail.com>

NTB: ntb_transport: Do not turn the peer check off on one mismatch

This commit retries link setup up to NTB_PEER_CHECK_TRIES times when the
VERSION read-back from the peer scratchpad does not match, keeps peer_check
enabled once a read-back succeeds, and only schedules the rounded 1 s
periodic check when peer_check is enabled.

> diff --git a/drivers/ntb/ntb_transport.c b/drivers/ntb/ntb_transport.c
> index 8ee52dcc10181..3872b671c0a26 100644
> --- a/drivers/ntb/ntb_transport.c
> +++ b/drivers/ntb/ntb_transport.c

[ ... ]

> @@ -1046,6 +1049,7 @@ static void ntb_transport_link_teardown(struct ntb_=
transport_ctx *nt)
>  	lockdep_assert_held(&nt->link_event_lock);
> =20
>  	atomic_set(&nt->link_is_up, false);
> +	nt->peer_check_tries =3D 0;

[Severity: Medium]
Can nt->peer_check_tries remain non-zero across links when
ntb_transport_link_work() exits without calling
ntb_transport_link_teardown()?

ntb_transport_link_teardown() only runs when NT_LINK_DOWN is set or when an
already-up link sees a peer reset.  While nt->link_is_up is still false,
ntb_transport_link_work() can stop retrying without calling it: on an rc < 0
failure at out1:, or when ntb_link_is_up() !=3D 1 on entry or at out:.

On a quick link bounce, ntb_transport_event_callback() can observe the link
back up (via live MMIO reads such as ntb_epf_link_is_up()) and never set
NT_LINK_DOWN, and an out1: failure while the link stays up emits no link-do=
wn
event at all.

The next link setup then starts with a stale count, reducing or exhausting
the retry budget so a single mismatch can leave nt->peer_check false and
disable peer-reset detection for that link.  Resetting nt->peer_check_tries
to 0 on the non-rescheduling exits in ntb_transport_link_work() fixes this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210031104.2544=
-1-kaynak.oguzhan0@gmail.com?part=3D3
