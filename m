Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798427499;
	b=Olh6leAvh2xkRAx9ghPkk32uYCeKGL9/3ElCSSJgLJnujBbzxYquPpUveJWREblG7uXX
	 aaQZeRxqQuqDWwbGaZ64hAnO41/DfR4kswM13a2t/wgzThh2DV29sCc5/5cinKSj/BBPN
	 IqykKTftQMhEFGckeQPv0wyRjs6xuG/+uB6pCiFZGDh9Ux4E2gVbJxSoEXjDJV0LmxyCv
	 pzfY16bfdt0qH9yWG/ZMBA1WeublkJe1mwmme6le8rspIH90ph0k0t7teVZ7NMMUkGj8a
	 DOz0+GuczC+Otk32rF3NyyPaBbeJ7H+CO8Dgt6iQzUYgO24pWtZO3vWJxvjK/rI1m1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798427499;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=KwQ9iulr8z/YoJTKBPYMYTId8dHcvqZdGRx9rXFJuI4=;
	b=c+YtIfu/+yFOJgK8N7ldEONUBk9ppFVBy5b2TYWlJO4aJKS4455ocdTUoQ9PdxKQv/qQ
	 r6qdnY0QpsnuyqGl8ZNoXgxOyqyY0cVeW884Gb082fDnlxgswDcwaBXJvaCfxj9d8G2jz
	 G7Jfiq21rpZlE40I0GPJdgVoLlIY5C65bwt5/duX1iqv5/B2e85cv+mWVd2ctvnM5C7k8
	 QLaA4v88oygvKDC5yP/5qdfrEY1ZK+ynUVZ01+YPemso8AxipW/eO+GVC9846ZR2j+jlm
	 8bdsrrbhN8pgFo7Y7pJaKXVEv7aTNdRG5li8YHzhbczQQHwnLjKuFLXChO0gfnO0zuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rowland.harvard.edu;
	spf=fail smtp.mailfrom=g.harvard.edu;
	dkim=pass header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=WrNLXQGf;
	arc=none smtp.remote-ip=209.85.222.178
Received: from mail-qk1-f178.google.com (mail-qk1-f178.google.com [209.85.222.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E2DA606A683
	for <lkmm@lists.linux.dev>; Mon, 28 Dec 2026 03:11:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E2DA606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rowland.harvard.edu
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=g.harvard.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=WrNLXQGf
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-94c9138f7edso634717185a.1
        for <lkmm@lists.linux.dev>; Sun, 27 Dec 2026 19:11:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rowland.harvard.edu; s=google; t=1798427497; x=1799032297; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KwQ9iulr8z/YoJTKBPYMYTId8dHcvqZdGRx9rXFJuI4=;
        b=WrNLXQGftNjxc8DJbp55ZJneSkpbY/MP50xFq35gwy7kpx8f0ZaUT0p+MKZ64uKwdJ
         4SM2ARvRN+/ZbacDKCDsIKyqGjpSgXPOOXL99qKmo3NvWxrpJc+l7fcy4LJrKbPgZlnb
         nDqPiIWxfCK87aCgCBiYclFyZWA/LGUQ/XE5Ukc0x1UAVK9JL77jIgJ3gn1+9H9Nluj6
         iwOTbAzq4eX1kGQnkPjd+rh+C7swbh8BbQU+6Jo7PB3rqOHVgLdYGCi0RQyaZlnbnfeL
         RnY95yZFt+2VxbjCcfhR5R36AxhQh44bk++LxYPl+PJFM0wWR0QGHU05JCmt8MtGE+69
         KGVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798427497; x=1799032297;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KwQ9iulr8z/YoJTKBPYMYTId8dHcvqZdGRx9rXFJuI4=;
        b=OKuExA4TBR7+Jm2ccKylN4vwnGgVVU+IcLTqeSDRPX2sXUjQYcDaVTGMFWkT38PP2d
         S6pn6+knMhKeJAvIvMhrB0X/avmIlFIkxHp9wGjlHvdvV1/EtccocXDQW0nrZlbI6jWn
         ZcNdznqLa5apqH0rYinU9uakbex6m7Rcyu4B2TqSaI0I4ViBOkiZl7Q2I1swv3wHvECg
         GNrBsiAOq6v4nGY+REM5HCG0BVcr1gwSKNAAhUiRQ4KNWdmFdmaPKlHseq64142sqDuT
         bYBOf+0sEp91KC+9KfF/6LSiKa1eKBdVxpIPr69NgG0bTS2n6qJeuz+yWA7zcVsMdM7I
         6kLg==
X-Forwarded-Encrypted: i=1; AL+hErGz/xk4f6odBsbyxF9zq4P2tT4jZXXcH8KEJhQ+bzyI2ou3kk4D/CzIlFOMUWVCMTIq+i2v@lists.linux.dev
X-Gm-Message-State: AB4q+uF/vKt0MKk4e6oQW5mljNgxqdBd8cvC3rL3UpPml0anawL/vI93
	cBh7zz+9VVotty2iwgFFH4wF8eg3HvsgtxNrDC0W8TFOHRPtO5UQvFQAgjzQtf6dmQ==
X-Gm-Gg: AZFdTZdzFNVP0eU3h1pNDoo60d4PzDD1uFKkJfDQy/SQ5qzf4VoOoIV4NSV2JXGbpZF
	gCTMDH4u+SptYlWcbAZZDTjw3l3wSF4vDcJow2clH4Zoq3g1AkpQMc42mLjCs8fvvu79h3SXxk3
	XtECD6WLVnL2KSSPzvtcRi82twZwHwnoUgOjs1PIRS3Ip3Y5O830GqAweHKjvLNpOOn9v8/QAuD
	Y5PQBNJNrdsHJ+JhHe1fEXM/nK4epSH81h2/JIQwmdXvUxJJNb6PH7SLyPEN6AYb6eEXjWQus4l
	RxzNdQ9ca9is7oFYJ2ZhAxEqjd1gpq40NsM6tXBshLDryuHeoNIk3ISjlrKCWoU26TSIbLjJIb3
	OfAtMlm6KQmnTulAYoab+vo2oSwbPxURge1Kw9XC7V6qyRvSOa6JqoxXgxWDeVv+C5aKQcJ+XqB
	7iec/hj6tB8WHqboU06Ktdv6nWbhjldZNgNoUWdx+SR7wn/ZArqv/aVa6g02c6cUowxytVL7J7I
	IDe5OrgNVHkyX2ftUclzfa4UpgUN5Hr/9qK8gyVlrpC2pY2zu3YonLHegEVNmGZcxGvNzqgk3LP
	RwBil/oiP5g7qFxla+9wfhEJFpao2UYxGFLgwCPlp9PQAsyb1ts=
X-Received: by 2002:a05:620a:2a12:b0:94c:b4e5:a911 with SMTP id af79cd13be357-95627842395mr3151530385a.8.1798427497356;
        Sun, 27 Dec 2026 19:11:37 -0800 (PST)
Received: from rowland.harvard.edu ([2601:19b:d00:161a::83b6])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951dfbf101csm2085666685a.32.2026.12.27.19.11.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 19:11:36 -0800 (PST)
Date: Sun, 27 Dec 2026 22:11:33 -0500
From: Alan Stern <stern@rowland.harvard.edu>
To: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: "Paul E. McKenney" <paulmck@kernel.org>, rcu@vger.kernel.org,
	linux-kernel@vger.kernel.org, Andrea Parri <parri.andrea@gmail.com>,
	Will Deacon <will@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Boqun Feng <boqun@kernel.org>, Nicholas Piggin <npiggin@gmail.com>,
	David Howells <dhowells@redhat.com>,
	Jade Alglave <j.alglave@ucl.ac.uk>,
	Luc Maranget <luc.maranget@inria.fr>, lkmm@lists.linux.dev,
	Catalin Marinas <catalin.marinas@arm.com>,
	Mark Rutland <mark.rutland@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	"James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>,
	Helge Deller <deller@gmx.de>, linux-parisc@vger.kernel.org,
	linux-arch@vger.kernel.org,
	Frederic Weisbecker <frederic@kernel.org>,
	Neeraj Upadhyay <neeraj.upadhyay@kernel.org>,
	Joel Fernandes <joelagnelf@nvidia.com>,
	Josh Triplett <josh@joshtriplett.org>,
	Uladzislau Rezki <urezki@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Lai Jiangshan <jiangshanlai@gmail.com>,
	Zqiang <qiang.zhang@linux.dev>, netdev@vger.kernel.org,
	Arnd Bergmann <arnd@arndb.de>,
	Christian Brauner <brauner@kernel.org>,
	Akira Yokosawa <akiyks@gmail.com>,
	Daniel Lustig <dlustig@nvidia.com>
Subject: Re: [RFC PATCH 0/4] rcu: Order initialization before the stores
 after rcu_assign_pointer()
Message-ID: <33e532e7-3c75-4fc9-b5e3-b42369321419@rowland.harvard.edu>
References: <cover.1798403086.git.mathieu.desnoyers@efficios.com>
X-Mailing-List: lkmm@lists.linux.dev
List-Id: <lkmm.lists.linux.dev>
List-Post: <mailto:lkmm@lists.linux.dev>
List-Help: <mailto:lkmm+help@lists.linux.dev>
List-Subscribe: <mailto:lkmm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:lkmm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:lkmm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1798403086.git.mathieu.desnoyers@efficios.com>

On Sun, Dec 27, 2026 at 03:32:22PM -0500, Mathieu Desnoyers wrote:
> On arm64 and parisc, the memory model allows an RCU reader to see an object
> before its initialization. The reader would then follow an invalid pointer,
> and could crash the kernel.
> 
> This needs an updater which does two steps in the same critical section:
> 
> - it publishes an object with rcu_assign_pointer(),
> - it then stores a pointer to this object in another place, without
>   rcu_assign_pointer().
> 
> rcu_assign_pointer() orders the initialization of the object before its own
> store, but not before this later store. These updaters do the two steps:
> 
> - RCU lists, when an entry is added and the entry before it is then
>   deleted: sctp, nf_tables, mac80211 and TCP congestion control.
> - RCU lists which are also read backward. list_add_rcu() alone does both
>   steps, for ->next and then for ->prev: the namespace tree.
> - rbtrees, when the insertion does a rotation: xfrm and nexthop.
> 
> Only the list users in networking and most users of the rbtree were
> checked. Other code can have the same problem.

It seems that things like list deletion have other problems in addition 
to this one (although this is a particularly bad manifestation).

For example, suppose you have an RCU-protected list containing A, B, C, 
D, and E, and you do:

	list_del_rcu(D);
	list_del_rcu(B);

Naively, it would be logical to assume that a reader traversing the list 
could encounter A, B, C, E but would never encounter A, C, D, E.  But 
the unordered stores used by list_del_rcu() do not guarantee this.

Maybe a better solution would be just to use store-releases in 
list_del_rcu() and related routines.  What do you think?

Alan Stern
