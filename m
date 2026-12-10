Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796873766;
	b=YuAw4+b1ROaM/z+08/seK6HavoKiR5ZNrC2WmHkGs0WruwFRxv+F6mne0R6N6MswYL4R
	 jaIyRYYA9eHbbg6WQKAQ7+56eHo+opo122viorl/qyISo1BNRaYVVZdneQaIBOv/qEoU9
	 gxTOm1M8IXdr31HRordWJ3g7fr7Ur7/1jJBAzGKSx2RCvEza8HqCSLNaH3Sqrfda47wQm
	 +d2KeQXOeRDWvS2eQnOtXwB3gIg2kdlk0j9aqScwBFV7TSII3UmTJ6Dc8tHHRw2N9Ma2U
	 9I1cK9M4yCv4IoO8p0JoEoOVb70n0x2JUDleFN9gufPQxK8xwpEgvXGWqGec1STvlWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796873766;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DPgA+gXAYdvN0ENGgw6/uP67GZ0uNkn6xq43lmM8S+o=;
	b=Qa1HCjYunpXG1ftv3ro13F6brgyTnYMqmLJKdIzsRjAkbC4pxOsB6E3e9+Iyh0OE43Bc
	 CuNNmuxQsRSAoBmVUAEaWszuicqzo7dWE4hbPyBE/Sn1GVyBPjj1McVelBDfbOaibHVaw
	 XmoP+XX54Ur2krjAKXEIJvwwcO0aH2hwbdiOiFsSNw6VktZuyVELvEccV4Xys0kkKc4PF
	 Rx6trK1xWEa5yjfD6RwctzIPDhNCJRuKGvmm62SD9pGZJMM1Q+E5Pfrh8oEP2C8kVpE+n
	 MAzvFWUjHiuRED6/vn4hYmxjZYfNdaHynT8qrQbOrVQ6qIkZ7Vg5+JM/aNwNNkprg+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FMiaR30U;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FFA3606A31A
	for <ntb@lists.linux.dev>; Thu, 10 Dec 2026 03:36:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FMiaR30U
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D958C1F0092B;
	Thu, 10 Dec 2026 03:36:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796873766;
	bh=DPgA+gXAYdvN0ENGgw6/uP67GZ0uNkn6xq43lmM8S+o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FMiaR30U5rCN5V2+tZZZh9qLLg7YZvGXXskXD98GQNFMajuVcbi7ngpLqod1w6yZV
	 NaQ/bBRxGzhZ56FIekZCB+Y7g5uTCJEsiPFKfz8nCSGSXl7KvMTTVMZiQOgJMiwRw3
	 Q+bmRGIcvB6pr0Cr47WdPKaLuwVp/8ANvnOlySTLXAt8sTB2hQS4fd9uCitvJFyJRL
	 uNFZtHYhph3KylJbZOjX9Wf8ViuMjwyLkppAr0mCefbk/rS/HKKC2kTUbfNp7/m4oH
	 JvBRITzuCYFyB5+ccdUhLKhRBVmQrmkvpnZ3swEIScG3G3pQWpnZjxr/CY7tWX965x
	 aoIbr41CdaNeg==
Message-ID: <sashiko-outbox-260091@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/3] NTB: ntb_transport: Handle link events in one
 work item
Reply-To: sashiko-reviews@lists.linux.dev
To: "Oguzhan KAYNAK" <kaynak.oguzhan0@gmail.com>
Cc: ntb@lists.linux.dev
In-Reply-To: <20261210031104.2544-2-kaynak.oguzhan0@gmail.com>
References: <20261210031104.2544-1-kaynak.oguzhan0@gmail.com>
 <20261210031104.2544-2-kaynak.oguzhan0@gmail.com>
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
Date: Thu, 10 Dec 2026 03:36:05 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] ntb_transport: stale NT_LINK_DOWN in link_work desyncs QP
  rings
- [Medium] ntb_transport: unsynchronized event callback races with
  link_work
- [Medium] ntb: ntb_transport_clear_spads() loops non-posted MMIO reads
  in hardirq
--

commit 467422a907386b059e0513734529e2e881f627bb
Author: Dave Jiang <dave.jiang@intel.com>

NTB: ntb_transport: Handle link events in one work item

This commit consolidates link-up and link-down handling into
ntb_transport_link_work() using an NT_LINK_DOWN flag, clears local
scratchpads directly in ntb_transport_event_callback(), and checks the
peer's VERSION scratchpad on link events while the link is already up.

Link: https://lore.kernel.org/r/20261206070959.8519-1-kaynak.oguzhan0@gmail=
.com/

> diff --git a/drivers/ntb/ntb_transport.c b/drivers/ntb/ntb_transport.c
> index 3cf2d778bf925..40d1fdf36aab2 100644
> --- a/drivers/ntb/ntb_transport.c
> +++ b/drivers/ntb/ntb_transport.c

[ ... ]

> @@ -1016,16 +1019,27 @@ static void ntb_qp_link_down(struct ntb_transport=
_qp *qp)
>  	schedule_work(&qp->link_cleanup);
>  }
> =20
> -static void ntb_transport_link_cleanup(struct ntb_transport_ctx *nt)
> +/*
> + * The scratchpad registers keep the values if the remote side goes down,
> + * blast them to give them a sane value the next time they are accessed.
> + * Called from the link event callback, so it must not sleep.
> + */
> +static void ntb_transport_clear_spads(struct ntb_transport_ctx *nt)
>  {
> -	struct ntb_transport_qp *qp;
> -	u64 qp_bitmap_alloc;
>  	unsigned int i, count;
> =20
> -	if (!atomic_read(&nt->link_is_up))
> -		cancel_delayed_work_sync(&nt->link_work);
> +	count =3D ntb_spad_count(nt->ndev);
> +	for (i =3D 0; i < count; i++)
> +		ntb_spad_write(nt->ndev, i, 0);
> +}

[Severity: Medium]
Is it safe to loop over all scratchpads here from hardirq context with
ntb->ctx_lock held?

ntb_link_event() invokes ntb_transport_event_callback() under
spin_lock_irqsave(&ntb->ctx_lock), which is shared with ntb_db_event(), and
ntb_epf_vec_isr() calls ntb_link_event() directly from a hardirq handler.
Contrary to the commit message, ntb_epf_spad_write() is not just an MMIO
store; it executes a non-posted PCIe MMIO readl() on every write:

drivers/ntb/hw/epf/ntb_hw_epf.c:ntb_epf_spad_write() {
    ...
	offset =3D readl(ndev->ctrl_reg + NTB_EPF_SPAD_OFFSET);
	offset +=3D (idx << 2);
	writel(val, ndev->ctrl_reg + offset);
    ...
}

On ntb_hw_epf devices configured with 64 or 128 scratchpads (and no upper
cap beyond BAR size in configfs), every link-down interrupt performs 64 to
128+ sequential PCIe read round-trips with local interrupts disabled,
spiking hardirq latency and stalling concurrent ntb_db_event() ISRs on
ntb->ctx_lock.  Clearing only VERSION and QP_LINKS in the callback, as
ntb_transport_link_work() already does for peer resets, and leaving full
scratchpad cleanup to workqueue teardown would avoid the O(spad_count)
hardirq loop.

[ ... ]

> +/*
> + * Clear the scratchpads on the link-down event itself, not in the work:=
 a
> + * late clear can wipe what the peer writes for the next link-up, and the
> + * peer does not write again once it has read ours.
> + */
>  static void ntb_transport_event_callback(void *data)
>  {
>  	struct ntb_transport_ctx *nt =3D data;
> =20
> -	if (ntb_link_is_up(nt->ndev, NULL, NULL) =3D=3D 1)
> -		schedule_delayed_work(&nt->link_work, 0);
> -	else
> -		schedule_work(&nt->link_cleanup);
> +	if (ntb_link_is_up(nt->ndev, NULL, NULL) !=3D 1) {
> +		ntb_transport_clear_spads(nt);
> +		set_bit(NT_LINK_DOWN, &nt->link_flags);
> +	}
> +	mod_delayed_work(system_percpu_wq, &nt->link_work, 0);
>  }

[Severity: Medium]
Can a delayed ntb_transport_event_callback() race with
ntb_transport_link_work() and wipe live scratchpads after a rapid link
bounce?

ntb_link_event() serializes callbacks only under ntb->ctx_lock, whereas
ntb_transport_link_work() holds only nt->link_event_lock.  If CPU0 observes
ntb_link_is_up() !=3D 1 and is delayed before ntb_transport_clear_spads()
(for instance under KVM vCPU preemption or PREEMPT_RT), a quick link-up
allows CPU1 to finish the handshake first:

CPU0 (event_callback)             CPU1 (link_work)
ntb_link_is_up() !=3D 1
  (link bounces back up)
                                  test_and_clear_bit(NT_LINK_DOWN) =3D=3D 0
                                  ntb_link_is_up() =3D=3D 1
                                  completes handshake with peer
                                  atomic_set_release(&nt->link_is_up, 1)
ntb_transport_clear_spads()       <-- wipes live peer VERSION/QP_LINKS
set_bit(NT_LINK_DOWN)
mod_delayed_work(&nt->link_work)
                                  link_work re-runs:
                                    tears down live link
                                    reads local VERSION =3D=3D 0  <-- wedged

Because the peer has already read our VERSION and exited its retry loop, it
does not rewrite our scratchpads, leaving the link torn down and polling
VERSION =3D=3D 0 indefinitely.

>  static void ntb_transport_link_work(struct work_struct *work)
>  {
> @@ -1082,6 +1086,38 @@ static void ntb_transport_link_work(struct work_st=
ruct *work)
> =20
>  	guard(mutex)(&nt->link_event_lock);
> =20
> +	/*
> +	 * One work item handles both directions, so a link-down's teardown
> +	 * always runs before the next link-up's setup.
> +	 */
> +	if (test_and_clear_bit(NT_LINK_DOWN, &nt->link_flags))
> +		ntb_transport_link_teardown(nt);
> +
> +	if (ntb_link_is_up(ndev, NULL, NULL) !=3D 1)
> +		return;

[Severity: Medium]
What happens if a link bounce occurs while ntb_transport_link_work() is
already past this NT_LINK_DOWN check?

NT_LINK_DOWN is tested only once at entry, before sleeping setup calls in
ntb_msi_setup_mws() and ntb_set_mw() and before publishing nt->link_is_up:

CPU0 (event_callback)             CPU1 (link_work)
                                  test_and_clear_bit(NT_LINK_DOWN) =3D=3D 0
                                  ntb_set_mw() / setup in progress...
ntb_link_is_up() !=3D 1
ntb_transport_clear_spads()
set_bit(NT_LINK_DOWN)
mod_delayed_work(&nt->link_work)
  (link bounces up; peer writes
   post-bounce spads)
                                  finishes setup with post-bounce spads
                                  atomic_set_release(&nt->link_is_up, 1)
                                  schedules qp->link_work (QPs go live)
                                  link_work re-runs:
                                    test_and_clear_bit(NT_LINK_DOWN) =3D=3D=
 1
                                    ntb_transport_link_teardown()
                                      <-- frees MWs & resets QPs locally
                                    sees peer's post-bounce VERSION/QP_LINKS
                                    brings QPs up with zeroed rx_pkts

ntb_transport_link_teardown() clears MW translations and frees DMA buffers
under live peer writes, and resets local tx_index/rx_index/rx_pkts without
sending LINK_DOWN_FLAG.  Because teardown no longer clears local
scratchpads, the same link_work run immediately sees the peer's post-bounce
VERSION and QP_LINKS and brings local QPs back up with zeroed counters
while the peer stays live with advanced packet versions.  Subsequent frames
then fail the hdr->ver !=3D (u32)qp->rx_pkts check in ntb_process_rxc()
without advancing qp->rx_index, wedging RX permanently.  Rechecking
NT_LINK_DOWN before publishing nt->link_is_up would prevent bringing QPs up
against a stale link-down.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210031104.2544=
-1-kaynak.oguzhan0@gmail.com?part=3D1
