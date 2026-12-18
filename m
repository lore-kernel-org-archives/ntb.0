Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797567428;
	b=DBS5DZml4GGy6CXWLysE+X5UVKB5U6lr6d01rM7+g5aCdX4vj7pX8RxHUI10YAvWxmiG
	 npzHYgCBJxVcogmv4i+Hr8eZ4ILhRRt+oYPGFzDb0mq03g3kA66quhAbOxWdBO7TViPy/
	 CMVFFSyqONKBXO5GcXSGHqdNH9Xoq+38tkus+7pqjJZm85X1VdRKTBdSR3Eke+vGxJTWq
	 g4X++ZKO3creKLh0Vj/PFuxwk7Qs3u/LRhHC2/LxoWO7Z5NKu8lwIlEFw6i3EKiAp0u/Y
	 2xVNMM6ytsTxLsHrqa1bkShYkf7Jv/YMUF2imMKlec0FWmRRqxF7C+CcyODiBV40j0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797567428;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=KkTVIOebazBIT7GspUZNf0nHRSi0RPI+CC4N22PTI6E=;
	b=yOFYOcAHZzlxYTnpcJYff8Y1zbeHzq6WwyzAvpLbTOXkiWq4Vk1Lfl+qNdEJ2FcSstKU
	 Cg281PT//e01swe21R9pVSu4AE/96O8ldcF93BPG5oPh15YCBYTp8W2nDNTBJNuElv+sF
	 oO1+5X/KZQ7Zb66Sq4SRDUoH+UWHMvbO9cS1wCAe0FoEqBRejHOsOyj86NvLNMVZh64IV
	 LdG3h0xOyrYDTUyVmcH2aJ0AZ507J8KU+4mHsU8Djfvsn0xWb9Wy0EnI4KoH2WiC6efXA
	 0It++eQSM42C7BIdiYcCmbQRT8v6hTcaOz70EegqFcmhzJrtGoi7KXRvlV8hImx1hnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cFMaEPOv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B77A606A31D
	for <ntb@lists.linux.dev>; Fri, 18 Dec 2026 04:17:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cFMaEPOv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 89D771F000D9;
	Fri, 18 Dec 2026 04:17:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797567427;
	bh=KkTVIOebazBIT7GspUZNf0nHRSi0RPI+CC4N22PTI6E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cFMaEPOv2pVooHbJ+81HmK/yBpKsjNCCkncBcKpAqdYM4VrZvxs+zinGvSQjoCKCJ
	 QHfBmbzM+OJMWOqITU6luSpoHLIXFqbUdWpce8t6YPBKufBbtadiPj17hTl1nN1d35
	 YV0Vw6DsMPcrJreY52lt3lwqvHl7WAW8QVV3PatrF7AuuiqDs71nefNUsumOxUK0n5
	 21vn7H4rGJgyGipZHxMYTcT0a3O8qCLnykH+Hiqfjpyr/JRAxdOL2SH+ufkvrdX4ud
	 aGi0rrVbQKtZLWvPGs/cZ5qcuLuNyQo+86um95i6oO3Pr5aiMwps54SnU8TqohT22t
	 mIbMbbHPotclQ==
Message-ID: <sashiko-outbox-276689@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ntb: avoid deadlock canceling link_work under
 link_event_lock
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yangxi Xiang" <xyangxi5@gmail.com>
Cc: ntb@lists.linux.dev
In-Reply-To: <20261218040640.7029-1-xyangxi5@gmail.com>
References: <20261218040640.7029-1-xyangxi5@gmail.com>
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
Date: Fri, 18 Dec 2026 04:17:07 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] ntb: unlocked teardown race in ntb_transport_free() with
  link_work
- [Medium] ntb: stale link_work runs after link_cleanup on down link,
  disabling MSI
--

commit fb25f5955b49ea908107592b440693039f993b86
Author: Yangxi Xiang <xyangxi5@gmail.com>

ntb: avoid deadlock canceling link_work under link_event_lock

This commit replaces cancel_delayed_work_sync() with non-blocking
cancel_delayed_work() in ntb_transport_link_cleanup() to avoid a circular
locking dependency on nt->link_event_lock.

> diff --git a/drivers/ntb/ntb_transport.c b/drivers/ntb/ntb_transport.c
> index 93e9d3aaaaaa5..3b851fc7b47ab 100644
> --- a/drivers/ntb/ntb_transport.c
> +++ b/drivers/ntb/ntb_transport.c
> @@ -973,7 +973,7 @@ static void ntb_transport_link_cleanup(struct ntb_tra=
nsport_ctx *nt)
>  		}
> =20
>  	if (!nt->link_is_up)
> -		cancel_delayed_work_sync(&nt->link_work);
> +		cancel_delayed_work(&nt->link_work);
> =20
>  	for (i =3D 0; i < nt->mw_count; i++)
>  		ntb_free_mw(nt, i);

[Severity: High]
Can ntb_transport_free() now race with an active ntb_transport_link_work()
and free memory windows out from under it?

ntb_transport_free() calls ntb_transport_link_cleanup() without holding
nt->link_event_lock and before cancel_delayed_work_sync(&nt->link_work).
Previously, cancel_delayed_work_sync() inside ntb_transport_link_cleanup()
waited for an in-flight link_work while !nt->link_is_up.

With non-blocking cancel_delayed_work(), teardown during initial link
bring-up can run ntb_free_mw() concurrently with ntb_transport_link_work():

CPU0                              CPU1
ntb_transport_free()              ntb_transport_link_work()
  ntb_transport_link_cleanup()      lock(&nt->link_event_lock)
    cancel_delayed_work(...)        ntb_set_mw()
    ntb_free_mw()                     ntb_alloc_mw_buffer()
      ntb_mw_clear_trans()
      dma_free_attrs()
      mw->virt_addr =3D NULL
                                      ntb_mw_set_trans()  <-- freed DMA addr

This can leave a freed DMA address programmed in hardware, trigger a
double free via dma_free_attrs() on link_work's error path, or cause
use-after-free writes in ntb_transport_setup_qp_mw().

Canceling nt->link_cleanup and nt->link_work synchronously before calling
ntb_transport_link_cleanup() in ntb_transport_free() would avoid this.

[Severity: Medium]
If ntb_transport_link_work() is already dequeued and waiting on
nt->link_event_lock when a link-down cleanup runs, won't it proceed on a
down link and permanently disable MSI?

On a rapid link-up/link-down flap, non-blocking cancel_delayed_work()
cannot cancel a link_work instance that is already blocked on the mutex:

CPU0                              CPU1
ntb_transport_link_cleanup_work() ntb_transport_link_work()
  lock(&nt->link_event_lock)
                                    lock(&nt->link_event_lock) (blocks)
  ntb_transport_link_cleanup()
    cancel_delayed_work(...)
    ...
  unlock(&nt->link_event_lock)
                                    (acquires lock, link is down)
                                    ntb_msi_setup_mws() -> -ENOTCONN
                                    nt->use_msi =3D false  <-- MSI disabled

Because ntb_transport_link_work() does not recheck ntb_link_is_up() after
acquiring nt->link_event_lock, ntb_msi_setup_mws() fails with -ENOTCONN
from ntb_mw_get_align() and clears nt->use_msi for the lifetime of the
device, followed by peer scratchpad writes on a down link.

Checking ntb_link_is_up(ndev, NULL, NULL) !=3D 1 right after acquiring
nt->link_event_lock in ntb_transport_link_work() and returning early would
prevent this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218040640.7029=
-1-xyangxi5@gmail.com?part=3D1
